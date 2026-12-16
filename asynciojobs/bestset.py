"""
Schedulers and jobs requirements are essentially sets of jobs,
and from a semantic point of view, order does not matter.

However for debugging/cosmetic reasons,
keeping track of creation order can be convenient.

So we use ``OrderedSet``, from the ``ordered-set`` package, if available,
and resort to regular sets otherwise.
It can be installed with::

    pip install "asynciojobs[ordered]"
"""

# pylint: disable=e0401, w0611

try:
    from ordered_set import OrderedSet as BestSet
except ImportError:
    BestSet = set
