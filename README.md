# DocumentGroupFocusedSceneValueBug

`FocusedSceneValue` is unusable from `Commands` defined by `DocumentGroup` scenes when running on iOS, iPadOS, or visionOS. The issue is illustrated in [this blog post](https://philz.blog/documentgroup-breaks-focusedscenevalue-propagation/).

This repository is a sample project reproducing the bug (FB20116555). It also includes a sample workaround that you could use in your own projects. See [the post](https://philz.blog/documentgroup-breaks-focusedscenevalue-propagation/) for more usage details.
