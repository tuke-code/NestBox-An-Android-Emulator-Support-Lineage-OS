	.text
	.globl vkAcquireImageANDROID
	.type vkAcquireImageANDROID, %function
vkAcquireImageANDROID:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #0
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkAcquireNextImage2KHR
	.type vkAcquireNextImage2KHR, %function
vkAcquireNextImage2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #1
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkAcquireNextImageKHR
	.type vkAcquireNextImageKHR, %function
vkAcquireNextImageKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #2
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkAllocateCommandBuffers
	.type vkAllocateCommandBuffers, %function
vkAllocateCommandBuffers:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #3
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkAllocateDescriptorSets
	.type vkAllocateDescriptorSets, %function
vkAllocateDescriptorSets:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #4
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkAllocateMemory
	.type vkAllocateMemory, %function
vkAllocateMemory:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #5
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBeginCommandBuffer
	.type vkBeginCommandBuffer, %function
vkBeginCommandBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #6
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBeginCommandBufferAsyncGOOGLE
	.type vkBeginCommandBufferAsyncGOOGLE, %function
vkBeginCommandBufferAsyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #7
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBindBufferMemory
	.type vkBindBufferMemory, %function
vkBindBufferMemory:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #8
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBindBufferMemory2
	.type vkBindBufferMemory2, %function
vkBindBufferMemory2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #9
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBindBufferMemory2KHR
	.type vkBindBufferMemory2KHR, %function
vkBindBufferMemory2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #10
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBindImageMemory
	.type vkBindImageMemory, %function
vkBindImageMemory:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #11
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBindImageMemory2
	.type vkBindImageMemory2, %function
vkBindImageMemory2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #12
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBindImageMemory2KHR
	.type vkBindImageMemory2KHR, %function
vkBindImageMemory2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #13
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginDebugUtilsLabelEXT
	.type vkCmdBeginDebugUtilsLabelEXT, %function
vkCmdBeginDebugUtilsLabelEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #14
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginQuery
	.type vkCmdBeginQuery, %function
vkCmdBeginQuery:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #15
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginQueryIndexedEXT
	.type vkCmdBeginQueryIndexedEXT, %function
vkCmdBeginQueryIndexedEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #16
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginRenderPass
	.type vkCmdBeginRenderPass, %function
vkCmdBeginRenderPass:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #17
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginRenderPass2
	.type vkCmdBeginRenderPass2, %function
vkCmdBeginRenderPass2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #18
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginRenderPass2KHR
	.type vkCmdBeginRenderPass2KHR, %function
vkCmdBeginRenderPass2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #19
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginRendering
	.type vkCmdBeginRendering, %function
vkCmdBeginRendering:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #20
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginRenderingKHR
	.type vkCmdBeginRenderingKHR, %function
vkCmdBeginRenderingKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #21
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginTransformFeedbackEXT
	.type vkCmdBeginTransformFeedbackEXT, %function
vkCmdBeginTransformFeedbackEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #22
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindDescriptorSets
	.type vkCmdBindDescriptorSets, %function
vkCmdBindDescriptorSets:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #23
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindDescriptorSets2
	.type vkCmdBindDescriptorSets2, %function
vkCmdBindDescriptorSets2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #24
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindIndexBuffer
	.type vkCmdBindIndexBuffer, %function
vkCmdBindIndexBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #25
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindIndexBuffer2
	.type vkCmdBindIndexBuffer2, %function
vkCmdBindIndexBuffer2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #26
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindIndexBuffer2KHR
	.type vkCmdBindIndexBuffer2KHR, %function
vkCmdBindIndexBuffer2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #27
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindPipeline
	.type vkCmdBindPipeline, %function
vkCmdBindPipeline:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #28
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindTransformFeedbackBuffersEXT
	.type vkCmdBindTransformFeedbackBuffersEXT, %function
vkCmdBindTransformFeedbackBuffersEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #29
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindVertexBuffers
	.type vkCmdBindVertexBuffers, %function
vkCmdBindVertexBuffers:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #30
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindVertexBuffers2
	.type vkCmdBindVertexBuffers2, %function
vkCmdBindVertexBuffers2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #31
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindVertexBuffers2EXT
	.type vkCmdBindVertexBuffers2EXT, %function
vkCmdBindVertexBuffers2EXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #32
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBlitImage
	.type vkCmdBlitImage, %function
vkCmdBlitImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #33
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBlitImage2
	.type vkCmdBlitImage2, %function
vkCmdBlitImage2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #34
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBlitImage2KHR
	.type vkCmdBlitImage2KHR, %function
vkCmdBlitImage2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #35
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdClearAttachments
	.type vkCmdClearAttachments, %function
vkCmdClearAttachments:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #36
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdClearColorImage
	.type vkCmdClearColorImage, %function
vkCmdClearColorImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #37
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdClearDepthStencilImage
	.type vkCmdClearDepthStencilImage, %function
vkCmdClearDepthStencilImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #38
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBuffer
	.type vkCmdCopyBuffer, %function
vkCmdCopyBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #39
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBuffer2
	.type vkCmdCopyBuffer2, %function
vkCmdCopyBuffer2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #40
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBuffer2KHR
	.type vkCmdCopyBuffer2KHR, %function
vkCmdCopyBuffer2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #41
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBufferToImage
	.type vkCmdCopyBufferToImage, %function
vkCmdCopyBufferToImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #42
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBufferToImage2
	.type vkCmdCopyBufferToImage2, %function
vkCmdCopyBufferToImage2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #43
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBufferToImage2EP17VkCommandBuffer_TPhmPK24VkCopyBuffer
	.type vkCmdCopyBufferToImage2EP17VkCommandBuffer_TPhmPK24VkCopyBuffer, %function
vkCmdCopyBufferToImage2EP17VkCommandBuffer_TPhmPK24VkCopyBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #44
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBufferToImage2KHR
	.type vkCmdCopyBufferToImage2KHR, %function
vkCmdCopyBufferToImage2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #45
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBufferToImageEP17VkCommandBuffer_TPhmP9VkImage_T13VkIm
	.type vkCmdCopyBufferToImageEP17VkCommandBuffer_TPhmP9VkImage_T13VkIm, %function
vkCmdCopyBufferToImageEP17VkCommandBuffer_TPhmP9VkImage_T13VkIm:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #46
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBufferToImageImpl
	.type vkCmdCopyBufferToImageImpl, %function
vkCmdCopyBufferToImageImpl:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #47
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBufferToImageImplI17VkBufferImageCopyEEvP17VkCommandBu
	.type vkCmdCopyBufferToImageImplI17VkBufferImageCopyEEvP17VkCommandBu, %function
vkCmdCopyBufferToImageImplI17VkBufferImageCopyEEvP17VkCommandBu:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #48
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyBufferToImageImplI18VkBufferImageCopy2EEvP17VkCommandB
	.type vkCmdCopyBufferToImageImplI18VkBufferImageCopy2EEvP17VkCommandB, %function
vkCmdCopyBufferToImageImplI18VkBufferImageCopy2EEvP17VkCommandB:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #49
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyImage
	.type vkCmdCopyImage, %function
vkCmdCopyImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #50
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyImage2
	.type vkCmdCopyImage2, %function
vkCmdCopyImage2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #51
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyImage2KHR
	.type vkCmdCopyImage2KHR, %function
vkCmdCopyImage2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #52
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyImageToBuffer
	.type vkCmdCopyImageToBuffer, %function
vkCmdCopyImageToBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #53
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyImageToBuffer2
	.type vkCmdCopyImageToBuffer2, %function
vkCmdCopyImageToBuffer2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #54
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyImageToBuffer2KHR
	.type vkCmdCopyImageToBuffer2KHR, %function
vkCmdCopyImageToBuffer2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #55
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyQueryPoolResults
	.type vkCmdCopyQueryPoolResults, %function
vkCmdCopyQueryPoolResults:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #56
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDispatch
	.type vkCmdDispatch, %function
vkCmdDispatch:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #57
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDispatchBase
	.type vkCmdDispatchBase, %function
vkCmdDispatchBase:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #58
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDispatchIndirect
	.type vkCmdDispatchIndirect, %function
vkCmdDispatchIndirect:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #59
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDraw
	.type vkCmdDraw, %function
vkCmdDraw:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #60
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndexed
	.type vkCmdDrawIndexed, %function
vkCmdDrawIndexed:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #61
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndexedIndirect
	.type vkCmdDrawIndexedIndirect, %function
vkCmdDrawIndexedIndirect:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #62
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndexedIndirectCount
	.type vkCmdDrawIndexedIndirectCount, %function
vkCmdDrawIndexedIndirectCount:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #63
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndirect
	.type vkCmdDrawIndirect, %function
vkCmdDrawIndirect:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #64
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndirectByteCountEXT
	.type vkCmdDrawIndirectByteCountEXT, %function
vkCmdDrawIndirectByteCountEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #65
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndirectCount
	.type vkCmdDrawIndirectCount, %function
vkCmdDrawIndirectCount:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #66
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndDebugUtilsLabelEXT
	.type vkCmdEndDebugUtilsLabelEXT, %function
vkCmdEndDebugUtilsLabelEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #67
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndQuery
	.type vkCmdEndQuery, %function
vkCmdEndQuery:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #68
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndQueryIndexedEXT
	.type vkCmdEndQueryIndexedEXT, %function
vkCmdEndQueryIndexedEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #69
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndRenderPass
	.type vkCmdEndRenderPass, %function
vkCmdEndRenderPass:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #70
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndRenderPass2
	.type vkCmdEndRenderPass2, %function
vkCmdEndRenderPass2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #71
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndRenderPass2KHR
	.type vkCmdEndRenderPass2KHR, %function
vkCmdEndRenderPass2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #72
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndRendering
	.type vkCmdEndRendering, %function
vkCmdEndRendering:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #73
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndRenderingKHR
	.type vkCmdEndRenderingKHR, %function
vkCmdEndRenderingKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #74
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndTransformFeedbackEXT
	.type vkCmdEndTransformFeedbackEXT, %function
vkCmdEndTransformFeedbackEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #75
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdExecuteCommands
	.type vkCmdExecuteCommands, %function
vkCmdExecuteCommands:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #76
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdFillBuffer
	.type vkCmdFillBuffer, %function
vkCmdFillBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #77
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdInsertDebugUtilsLabelEXT
	.type vkCmdInsertDebugUtilsLabelEXT, %function
vkCmdInsertDebugUtilsLabelEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #78
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdNextSubpass
	.type vkCmdNextSubpass, %function
vkCmdNextSubpass:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #79
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdNextSubpass2
	.type vkCmdNextSubpass2, %function
vkCmdNextSubpass2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #80
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdNextSubpass2KHR
	.type vkCmdNextSubpass2KHR, %function
vkCmdNextSubpass2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #81
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPipelineBarrier
	.type vkCmdPipelineBarrier, %function
vkCmdPipelineBarrier:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #82
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPipelineBarrier2
	.type vkCmdPipelineBarrier2, %function
vkCmdPipelineBarrier2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #83
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPipelineBarrier2KHR
	.type vkCmdPipelineBarrier2KHR, %function
vkCmdPipelineBarrier2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #84
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushConstants
	.type vkCmdPushConstants, %function
vkCmdPushConstants:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #85
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushConstants2
	.type vkCmdPushConstants2, %function
vkCmdPushConstants2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #86
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushDescriptorSet
	.type vkCmdPushDescriptorSet, %function
vkCmdPushDescriptorSet:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #87
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushDescriptorSet2
	.type vkCmdPushDescriptorSet2, %function
vkCmdPushDescriptorSet2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #88
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushDescriptorSetWithTemplate
	.type vkCmdPushDescriptorSetWithTemplate, %function
vkCmdPushDescriptorSetWithTemplate:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #89
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushDescriptorSetWithTemplate2
	.type vkCmdPushDescriptorSetWithTemplate2, %function
vkCmdPushDescriptorSetWithTemplate2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #90
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdResetEvent
	.type vkCmdResetEvent, %function
vkCmdResetEvent:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #91
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdResetEvent2
	.type vkCmdResetEvent2, %function
vkCmdResetEvent2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #92
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdResetEvent2KHR
	.type vkCmdResetEvent2KHR, %function
vkCmdResetEvent2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #93
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdResetQueryPool
	.type vkCmdResetQueryPool, %function
vkCmdResetQueryPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #94
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdResolveImage
	.type vkCmdResolveImage, %function
vkCmdResolveImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #95
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdResolveImage2
	.type vkCmdResolveImage2, %function
vkCmdResolveImage2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #96
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdResolveImage2KHR
	.type vkCmdResolveImage2KHR, %function
vkCmdResolveImage2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #97
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetBlendConstants
	.type vkCmdSetBlendConstants, %function
vkCmdSetBlendConstants:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #98
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCheckpointNV
	.type vkCmdSetCheckpointNV, %function
vkCmdSetCheckpointNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #99
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetColorWriteEnableEXT
	.type vkCmdSetColorWriteEnableEXT, %function
vkCmdSetColorWriteEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #100
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCullMode
	.type vkCmdSetCullMode, %function
vkCmdSetCullMode:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #101
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCullModeEXT
	.type vkCmdSetCullModeEXT, %function
vkCmdSetCullModeEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #102
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthBias
	.type vkCmdSetDepthBias, %function
vkCmdSetDepthBias:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #103
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthBiasEnable
	.type vkCmdSetDepthBiasEnable, %function
vkCmdSetDepthBiasEnable:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #104
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthBiasEnableEXT
	.type vkCmdSetDepthBiasEnableEXT, %function
vkCmdSetDepthBiasEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #105
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthBounds
	.type vkCmdSetDepthBounds, %function
vkCmdSetDepthBounds:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #106
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthBoundsTestEnable
	.type vkCmdSetDepthBoundsTestEnable, %function
vkCmdSetDepthBoundsTestEnable:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #107
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthBoundsTestEnableEXT
	.type vkCmdSetDepthBoundsTestEnableEXT, %function
vkCmdSetDepthBoundsTestEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #108
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthCompareOp
	.type vkCmdSetDepthCompareOp, %function
vkCmdSetDepthCompareOp:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #109
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthCompareOpEXT
	.type vkCmdSetDepthCompareOpEXT, %function
vkCmdSetDepthCompareOpEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #110
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthTestEnable
	.type vkCmdSetDepthTestEnable, %function
vkCmdSetDepthTestEnable:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #111
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthTestEnableEXT
	.type vkCmdSetDepthTestEnableEXT, %function
vkCmdSetDepthTestEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #112
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthWriteEnable
	.type vkCmdSetDepthWriteEnable, %function
vkCmdSetDepthWriteEnable:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #113
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthWriteEnableEXT
	.type vkCmdSetDepthWriteEnableEXT, %function
vkCmdSetDepthWriteEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #114
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDeviceMask
	.type vkCmdSetDeviceMask, %function
vkCmdSetDeviceMask:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #115
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetEvent
	.type vkCmdSetEvent, %function
vkCmdSetEvent:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #116
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetEvent2
	.type vkCmdSetEvent2, %function
vkCmdSetEvent2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #117
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetEvent2KHR
	.type vkCmdSetEvent2KHR, %function
vkCmdSetEvent2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #118
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetFrontFace
	.type vkCmdSetFrontFace, %function
vkCmdSetFrontFace:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #119
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetFrontFaceEXT
	.type vkCmdSetFrontFaceEXT, %function
vkCmdSetFrontFaceEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #120
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetLineStipple
	.type vkCmdSetLineStipple, %function
vkCmdSetLineStipple:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #121
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetLineStippleEXT
	.type vkCmdSetLineStippleEXT, %function
vkCmdSetLineStippleEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #122
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetLineStippleKHR
	.type vkCmdSetLineStippleKHR, %function
vkCmdSetLineStippleKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #123
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetLineWidth
	.type vkCmdSetLineWidth, %function
vkCmdSetLineWidth:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #124
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetLogicOpEXT
	.type vkCmdSetLogicOpEXT, %function
vkCmdSetLogicOpEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #125
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetPatchControlPointsEXT
	.type vkCmdSetPatchControlPointsEXT, %function
vkCmdSetPatchControlPointsEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #126
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetPrimitiveRestartEnable
	.type vkCmdSetPrimitiveRestartEnable, %function
vkCmdSetPrimitiveRestartEnable:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #127
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetPrimitiveRestartEnableEXT
	.type vkCmdSetPrimitiveRestartEnableEXT, %function
vkCmdSetPrimitiveRestartEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #128
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetPrimitiveTopology
	.type vkCmdSetPrimitiveTopology, %function
vkCmdSetPrimitiveTopology:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #129
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetPrimitiveTopologyEXT
	.type vkCmdSetPrimitiveTopologyEXT, %function
vkCmdSetPrimitiveTopologyEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #130
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetRasterizerDiscardEnable
	.type vkCmdSetRasterizerDiscardEnable, %function
vkCmdSetRasterizerDiscardEnable:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #131
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetRasterizerDiscardEnableEXT
	.type vkCmdSetRasterizerDiscardEnableEXT, %function
vkCmdSetRasterizerDiscardEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #132
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetRayTracingPipelineStackSizeKHR
	.type vkCmdSetRayTracingPipelineStackSizeKHR, %function
vkCmdSetRayTracingPipelineStackSizeKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #133
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetRenderingAttachmentLocations
	.type vkCmdSetRenderingAttachmentLocations, %function
vkCmdSetRenderingAttachmentLocations:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #134
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetRenderingInputAttachmentIndices
	.type vkCmdSetRenderingInputAttachmentIndices, %function
vkCmdSetRenderingInputAttachmentIndices:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #135
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetScissor
	.type vkCmdSetScissor, %function
vkCmdSetScissor:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #136
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetScissorWithCount
	.type vkCmdSetScissorWithCount, %function
vkCmdSetScissorWithCount:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #137
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetScissorWithCountEXT
	.type vkCmdSetScissorWithCountEXT, %function
vkCmdSetScissorWithCountEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #138
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetStencilCompareMask
	.type vkCmdSetStencilCompareMask, %function
vkCmdSetStencilCompareMask:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #139
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetStencilOp
	.type vkCmdSetStencilOp, %function
vkCmdSetStencilOp:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #140
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetStencilOpEXT
	.type vkCmdSetStencilOpEXT, %function
vkCmdSetStencilOpEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #141
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetStencilReference
	.type vkCmdSetStencilReference, %function
vkCmdSetStencilReference:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #142
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetStencilTestEnable
	.type vkCmdSetStencilTestEnable, %function
vkCmdSetStencilTestEnable:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #143
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetStencilTestEnableEXT
	.type vkCmdSetStencilTestEnableEXT, %function
vkCmdSetStencilTestEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #144
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetStencilWriteMask
	.type vkCmdSetStencilWriteMask, %function
vkCmdSetStencilWriteMask:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #145
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetViewport
	.type vkCmdSetViewport, %function
vkCmdSetViewport:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #146
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetViewportWithCount
	.type vkCmdSetViewportWithCount, %function
vkCmdSetViewportWithCount:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #147
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetViewportWithCountEXT
	.type vkCmdSetViewportWithCountEXT, %function
vkCmdSetViewportWithCountEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #148
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdTraceRaysIndirectKHR
	.type vkCmdTraceRaysIndirectKHR, %function
vkCmdTraceRaysIndirectKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #149
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdTraceRaysKHR
	.type vkCmdTraceRaysKHR, %function
vkCmdTraceRaysKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #150
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdUpdateBuffer
	.type vkCmdUpdateBuffer, %function
vkCmdUpdateBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #151
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWaitEvents
	.type vkCmdWaitEvents, %function
vkCmdWaitEvents:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #152
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWaitEvents2
	.type vkCmdWaitEvents2, %function
vkCmdWaitEvents2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #153
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWaitEvents2KHR
	.type vkCmdWaitEvents2KHR, %function
vkCmdWaitEvents2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #154
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWriteTimestamp
	.type vkCmdWriteTimestamp, %function
vkCmdWriteTimestamp:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #155
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWriteTimestamp2
	.type vkCmdWriteTimestamp2, %function
vkCmdWriteTimestamp2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #156
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWriteTimestamp2KHR
	.type vkCmdWriteTimestamp2KHR, %function
vkCmdWriteTimestamp2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #157
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCollectDescriptorPoolIdsGOOGLE
	.type vkCollectDescriptorPoolIdsGOOGLE, %function
vkCollectDescriptorPoolIdsGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #158
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCommandBuffer
	.type vkCommandBuffer, %function
vkCommandBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #159
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCommandBufferHostSyncGOOGLE
	.type vkCommandBufferHostSyncGOOGLE, %function
vkCommandBufferHostSyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #160
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCommandPool
	.type vkCommandPool, %function
vkCommandPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #161
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyImageToImage
	.type vkCopyImageToImage, %function
vkCopyImageToImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #162
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyImageToImageEXT
	.type vkCopyImageToImageEXT, %function
vkCopyImageToImageEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #163
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyImageToMemory
	.type vkCopyImageToMemory, %function
vkCopyImageToMemory:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #164
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyImageToMemoryEXT
	.type vkCopyImageToMemoryEXT, %function
vkCopyImageToMemoryEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #165
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyMemoryToImage
	.type vkCopyMemoryToImage, %function
vkCopyMemoryToImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #166
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyMemoryToImageEXT
	.type vkCopyMemoryToImageEXT, %function
vkCopyMemoryToImageEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #167
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateBuffer
	.type vkCreateBuffer, %function
vkCreateBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #168
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateBufferView
	.type vkCreateBufferView, %function
vkCreateBufferView:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #169
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateBufferWithRequirementsGOOGLE
	.type vkCreateBufferWithRequirementsGOOGLE, %function
vkCreateBufferWithRequirementsGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #170
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateCommandPool
	.type vkCreateCommandPool, %function
vkCreateCommandPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #171
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateComputePipelines
	.type vkCreateComputePipelines, %function
vkCreateComputePipelines:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #172
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDebugReportCallbackEXT
	.type vkCreateDebugReportCallbackEXT, %function
vkCreateDebugReportCallbackEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #173
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDebugUtilsMessengerEXT
	.type vkCreateDebugUtilsMessengerEXT, %function
vkCreateDebugUtilsMessengerEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #174
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDescriptorPool
	.type vkCreateDescriptorPool, %function
vkCreateDescriptorPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #175
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDescriptorSetLayout
	.type vkCreateDescriptorSetLayout, %function
vkCreateDescriptorSetLayout:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #176
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDescriptorUpdateTemplate
	.type vkCreateDescriptorUpdateTemplate, %function
vkCreateDescriptorUpdateTemplate:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #177
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDescriptorUpdateTemplateKHR
	.type vkCreateDescriptorUpdateTemplateKHR, %function
vkCreateDescriptorUpdateTemplateKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #178
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDevice
	.type vkCreateDevice, %function
vkCreateDevice:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #179
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateEvent
	.type vkCreateEvent, %function
vkCreateEvent:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #180
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateFence
	.type vkCreateFence, %function
vkCreateFence:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #181
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateFramebuffer
	.type vkCreateFramebuffer, %function
vkCreateFramebuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #182
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateGraphicsPipelines
	.type vkCreateGraphicsPipelines, %function
vkCreateGraphicsPipelines:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #183
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateImage
	.type vkCreateImage, %function
vkCreateImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #184
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateImageView
	.type vkCreateImageView, %function
vkCreateImageView:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #185
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateImageWithRequirementsGOOGLE
	.type vkCreateImageWithRequirementsGOOGLE, %function
vkCreateImageWithRequirementsGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #186
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateInstance
	.type vkCreateInstance, %function
vkCreateInstance:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #187
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateInstanceEPNS2_4base8BumpPoolEmPK20VkInstanceCreateInfoP
	.type vkCreateInstanceEPNS2_4base8BumpPoolEmPK20VkInstanceCreateInfoP, %function
vkCreateInstanceEPNS2_4base8BumpPoolEmPK20VkInstanceCreateInfoP:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #188
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateInstanceEPNS_4base8BumpPoolEmPK20VkInstanceCreateInfoPK
	.type vkCreateInstanceEPNS_4base8BumpPoolEmPK20VkInstanceCreateInfoPK, %function
vkCreateInstanceEPNS_4base8BumpPoolEmPK20VkInstanceCreateInfoPK:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #189
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreatePipelineCache
	.type vkCreatePipelineCache, %function
vkCreatePipelineCache:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #190
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreatePipelineLayout
	.type vkCreatePipelineLayout, %function
vkCreatePipelineLayout:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #191
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreatePrivateDataSlot
	.type vkCreatePrivateDataSlot, %function
vkCreatePrivateDataSlot:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #192
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreatePrivateDataSlotEXT
	.type vkCreatePrivateDataSlotEXT, %function
vkCreatePrivateDataSlotEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #193
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateQueryPool
	.type vkCreateQueryPool, %function
vkCreateQueryPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #194
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateRayTracingPipelinesKHR
	.type vkCreateRayTracingPipelinesKHR, %function
vkCreateRayTracingPipelinesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #195
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateRenderPass
	.type vkCreateRenderPass, %function
vkCreateRenderPass:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #196
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateRenderPass2
	.type vkCreateRenderPass2, %function
vkCreateRenderPass2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #197
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateRenderPass2KHR
	.type vkCreateRenderPass2KHR, %function
vkCreateRenderPass2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #198
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateSampler
	.type vkCreateSampler, %function
vkCreateSampler:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #199
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateSamplerYcbcrConversion
	.type vkCreateSamplerYcbcrConversion, %function
vkCreateSamplerYcbcrConversion:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #200
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateSamplerYcbcrConversionKHR
	.type vkCreateSamplerYcbcrConversionKHR, %function
vkCreateSamplerYcbcrConversionKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #201
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateSemaphore
	.type vkCreateSemaphore, %function
vkCreateSemaphore:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #202
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateShaderModule
	.type vkCreateShaderModule, %function
vkCreateShaderModule:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #203
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateSwapchainKHR
	.type vkCreateSwapchainKHR, %function
vkCreateSwapchainKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #204
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDebugReportMessageEXT
	.type vkDebugReportMessageEXT, %function
vkDebugReportMessageEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #205
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyBuffer
	.type vkDestroyBuffer, %function
vkDestroyBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #206
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyBufferView
	.type vkDestroyBufferView, %function
vkDestroyBufferView:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #207
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyCommandPool
	.type vkDestroyCommandPool, %function
vkDestroyCommandPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #208
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyDebugReportCallbackEXT
	.type vkDestroyDebugReportCallbackEXT, %function
vkDestroyDebugReportCallbackEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #209
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyDebugUtilsMessengerEXT
	.type vkDestroyDebugUtilsMessengerEXT, %function
vkDestroyDebugUtilsMessengerEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #210
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyDescriptorPool
	.type vkDestroyDescriptorPool, %function
vkDestroyDescriptorPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #211
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyDescriptorSetLayout
	.type vkDestroyDescriptorSetLayout, %function
vkDestroyDescriptorSetLayout:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #212
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyDescriptorUpdateTemplate
	.type vkDestroyDescriptorUpdateTemplate, %function
vkDestroyDescriptorUpdateTemplate:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #213
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyDescriptorUpdateTemplateKHR
	.type vkDestroyDescriptorUpdateTemplateKHR, %function
vkDestroyDescriptorUpdateTemplateKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #214
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyDevice
	.type vkDestroyDevice, %function
vkDestroyDevice:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #215
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyEvent
	.type vkDestroyEvent, %function
vkDestroyEvent:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #216
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyFence
	.type vkDestroyFence, %function
vkDestroyFence:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #217
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyFramebuffer
	.type vkDestroyFramebuffer, %function
vkDestroyFramebuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #218
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyImage
	.type vkDestroyImage, %function
vkDestroyImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #219
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyImageView
	.type vkDestroyImageView, %function
vkDestroyImageView:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #220
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyInstance
	.type vkDestroyInstance, %function
vkDestroyInstance:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #221
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyPipeline
	.type vkDestroyPipeline, %function
vkDestroyPipeline:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #222
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyPipelineCache
	.type vkDestroyPipelineCache, %function
vkDestroyPipelineCache:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #223
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyPipelineLayout
	.type vkDestroyPipelineLayout, %function
vkDestroyPipelineLayout:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #224
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyPrivateDataSlot
	.type vkDestroyPrivateDataSlot, %function
vkDestroyPrivateDataSlot:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #225
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyPrivateDataSlotEXT
	.type vkDestroyPrivateDataSlotEXT, %function
vkDestroyPrivateDataSlotEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #226
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyQueryPool
	.type vkDestroyQueryPool, %function
vkDestroyQueryPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #227
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyRenderPass
	.type vkDestroyRenderPass, %function
vkDestroyRenderPass:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #228
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroySampler
	.type vkDestroySampler, %function
vkDestroySampler:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #229
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroySamplerYcbcrConversion
	.type vkDestroySamplerYcbcrConversion, %function
vkDestroySamplerYcbcrConversion:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #230
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroySamplerYcbcrConversionKHR
	.type vkDestroySamplerYcbcrConversionKHR, %function
vkDestroySamplerYcbcrConversionKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #231
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroySemaphore
	.type vkDestroySemaphore, %function
vkDestroySemaphore:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #232
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyShaderModule
	.type vkDestroyShaderModule, %function
vkDestroyShaderModule:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #233
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroySurfaceKHR
	.type vkDestroySurfaceKHR, %function
vkDestroySurfaceKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #234
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroySwapchainKHR
	.type vkDestroySwapchainKHR, %function
vkDestroySwapchainKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #235
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDevice
	.type vkDevice, %function
vkDevice:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #236
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDeviceWaitIdle
	.type vkDeviceWaitIdle, %function
vkDeviceWaitIdle:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #237
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEndCommandBuffer
	.type vkEndCommandBuffer, %function
vkEndCommandBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #238
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEndCommandBufferAsyncGOOGLE
	.type vkEndCommandBufferAsyncGOOGLE, %function
vkEndCommandBufferAsyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #239
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEnumerateDeviceExtensionProperties
	.type vkEnumerateDeviceExtensionProperties, %function
vkEnumerateDeviceExtensionProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #240
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEnumerateDeviceLayerProperties
	.type vkEnumerateDeviceLayerProperties, %function
vkEnumerateDeviceLayerProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #241
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEnumerateInstanceExtensionProperties
	.type vkEnumerateInstanceExtensionProperties, %function
vkEnumerateInstanceExtensionProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #242
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEnumerateInstanceLayerProperties
	.type vkEnumerateInstanceLayerProperties, %function
vkEnumerateInstanceLayerProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #243
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEnumerateInstanceVersion
	.type vkEnumerateInstanceVersion, %function
vkEnumerateInstanceVersion:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #244
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEnumeratePhysicalDeviceGroups
	.type vkEnumeratePhysicalDeviceGroups, %function
vkEnumeratePhysicalDeviceGroups:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #245
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEnumeratePhysicalDevices
	.type vkEnumeratePhysicalDevices, %function
vkEnumeratePhysicalDevices:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #246
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkFence
	.type vkFence, %function
vkFence:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #247
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkFlushMappedMemoryRanges
	.type vkFlushMappedMemoryRanges, %function
vkFlushMappedMemoryRanges:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #248
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkFramebuffer
	.type vkFramebuffer, %function
vkFramebuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #249
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkFramebuffers
	.type vkFramebuffers, %function
vkFramebuffers:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #250
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkFreeCommandBuffers
	.type vkFreeCommandBuffers, %function
vkFreeCommandBuffers:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #251
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkFreeDescriptorSets
	.type vkFreeDescriptorSets, %function
vkFreeDescriptorSets:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #252
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkFreeMemory
	.type vkFreeMemory, %function
vkFreeMemory:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #253
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkFreeMemorySyncGOOGLE
	.type vkFreeMemorySyncGOOGLE, %function
vkFreeMemorySyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #254
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetAndroidHardwareBufferPropertiesANDROID
	.type vkGetAndroidHardwareBufferPropertiesANDROID, %function
vkGetAndroidHardwareBufferPropertiesANDROID:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #255
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBlobGOOGLE
	.type vkGetBlobGOOGLE, %function
vkGetBlobGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #256
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBlobInternal
	.type vkGetBlobInternal, %function
vkGetBlobInternal:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #257
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBufferDeviceAddress
	.type vkGetBufferDeviceAddress, %function
vkGetBufferDeviceAddress:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #258
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBufferDeviceAddressKHR
	.type vkGetBufferDeviceAddressKHR, %function
vkGetBufferDeviceAddressKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #259
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBufferMemoryRequirements
	.type vkGetBufferMemoryRequirements, %function
vkGetBufferMemoryRequirements:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #260
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBufferMemoryRequirements2
	.type vkGetBufferMemoryRequirements2, %function
vkGetBufferMemoryRequirements2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #261
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBufferMemoryRequirements2KHR
	.type vkGetBufferMemoryRequirements2KHR, %function
vkGetBufferMemoryRequirements2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #262
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBufferOpaqueCaptureAddress
	.type vkGetBufferOpaqueCaptureAddress, %function
vkGetBufferOpaqueCaptureAddress:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #263
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBufferOpaqueCaptureAddressKHR
	.type vkGetBufferOpaqueCaptureAddressKHR, %function
vkGetBufferOpaqueCaptureAddressKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #264
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDescriptorSetLayoutSupport
	.type vkGetDescriptorSetLayoutSupport, %function
vkGetDescriptorSetLayoutSupport:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #265
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDescriptorSetLayoutSupportKHR
	.type vkGetDescriptorSetLayoutSupportKHR, %function
vkGetDescriptorSetLayoutSupportKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #266
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceBufferMemoryRequirements
	.type vkGetDeviceBufferMemoryRequirements, %function
vkGetDeviceBufferMemoryRequirements:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #267
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceBufferMemoryRequirementsKHR
	.type vkGetDeviceBufferMemoryRequirementsKHR, %function
vkGetDeviceBufferMemoryRequirementsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #268
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceGroupPeerMemoryFeatures
	.type vkGetDeviceGroupPeerMemoryFeatures, %function
vkGetDeviceGroupPeerMemoryFeatures:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #269
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceGroupPresentCapabilitiesKHR
	.type vkGetDeviceGroupPresentCapabilitiesKHR, %function
vkGetDeviceGroupPresentCapabilitiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #270
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceGroupSurfacePresentModesKHR
	.type vkGetDeviceGroupSurfacePresentModesKHR, %function
vkGetDeviceGroupSurfacePresentModesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #271
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceImageMemoryRequirements
	.type vkGetDeviceImageMemoryRequirements, %function
vkGetDeviceImageMemoryRequirements:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #272
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceImageMemoryRequirementsKHR
	.type vkGetDeviceImageMemoryRequirementsKHR, %function
vkGetDeviceImageMemoryRequirementsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #273
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceImageSparseMemoryRequirements
	.type vkGetDeviceImageSparseMemoryRequirements, %function
vkGetDeviceImageSparseMemoryRequirements:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #274
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceImageSparseMemoryRequirementsKHR
	.type vkGetDeviceImageSparseMemoryRequirementsKHR, %function
vkGetDeviceImageSparseMemoryRequirementsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #275
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceImageSubresourceLayout
	.type vkGetDeviceImageSubresourceLayout, %function
vkGetDeviceImageSubresourceLayout:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #276
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceImageSubresourceLayoutKHR
	.type vkGetDeviceImageSubresourceLayoutKHR, %function
vkGetDeviceImageSubresourceLayoutKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #277
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceMemoryCommitment
	.type vkGetDeviceMemoryCommitment, %function
vkGetDeviceMemoryCommitment:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #278
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceMemoryOpaqueCaptureAddress
	.type vkGetDeviceMemoryOpaqueCaptureAddress, %function
vkGetDeviceMemoryOpaqueCaptureAddress:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #279
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceMemoryOpaqueCaptureAddressKHR
	.type vkGetDeviceMemoryOpaqueCaptureAddressKHR, %function
vkGetDeviceMemoryOpaqueCaptureAddressKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #280
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceProcAddr
	.type vkGetDeviceProcAddr, %function
vkGetDeviceProcAddr:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #281
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceQueue
	.type vkGetDeviceQueue, %function
vkGetDeviceQueue:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #282
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceQueue2
	.type vkGetDeviceQueue2, %function
vkGetDeviceQueue2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #283
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetEventStatus
	.type vkGetEventStatus, %function
vkGetEventStatus:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #284
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetFenceFdKHR
	.type vkGetFenceFdKHR, %function
vkGetFenceFdKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #285
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetFenceStatus
	.type vkGetFenceStatus, %function
vkGetFenceStatus:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #286
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageDrmFormatModifierPropertiesEXT
	.type vkGetImageDrmFormatModifierPropertiesEXT, %function
vkGetImageDrmFormatModifierPropertiesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #287
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageMemoryRequirements
	.type vkGetImageMemoryRequirements, %function
vkGetImageMemoryRequirements:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #288
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageMemoryRequirements2
	.type vkGetImageMemoryRequirements2, %function
vkGetImageMemoryRequirements2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #289
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageMemoryRequirements2KHR
	.type vkGetImageMemoryRequirements2KHR, %function
vkGetImageMemoryRequirements2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #290
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageSparseMemoryRequirements
	.type vkGetImageSparseMemoryRequirements, %function
vkGetImageSparseMemoryRequirements:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #291
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageSparseMemoryRequirements2
	.type vkGetImageSparseMemoryRequirements2, %function
vkGetImageSparseMemoryRequirements2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #292
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageSparseMemoryRequirements2KHR
	.type vkGetImageSparseMemoryRequirements2KHR, %function
vkGetImageSparseMemoryRequirements2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #293
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageSubresourceLayout
	.type vkGetImageSubresourceLayout, %function
vkGetImageSubresourceLayout:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #294
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageSubresourceLayout2
	.type vkGetImageSubresourceLayout2, %function
vkGetImageSubresourceLayout2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #295
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageSubresourceLayout2EXT
	.type vkGetImageSubresourceLayout2EXT, %function
vkGetImageSubresourceLayout2EXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #296
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageSubresourceLayout2KHR
	.type vkGetImageSubresourceLayout2KHR, %function
vkGetImageSubresourceLayout2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #297
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetInstanceProcAddr
	.type vkGetInstanceProcAddr, %function
vkGetInstanceProcAddr:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #298
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetLinearImageLayout2GOOGLE
	.type vkGetLinearImageLayout2GOOGLE, %function
vkGetLinearImageLayout2GOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #299
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetLinearImageLayoutGOOGLE
	.type vkGetLinearImageLayoutGOOGLE, %function
vkGetLinearImageLayoutGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #300
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetMemoryAndroidHardwareBufferANDROID
	.type vkGetMemoryAndroidHardwareBufferANDROID, %function
vkGetMemoryAndroidHardwareBufferANDROID:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #301
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetMemoryFdKHR
	.type vkGetMemoryFdKHR, %function
vkGetMemoryFdKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #302
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetMemoryFdPropertiesKHR
	.type vkGetMemoryFdPropertiesKHR, %function
vkGetMemoryFdPropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #303
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetMemoryHostAddressInfoGOOGLE
	.type vkGetMemoryHostAddressInfoGOOGLE, %function
vkGetMemoryHostAddressInfoGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #304
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetMemoryHostPointerPropertiesEXT
	.type vkGetMemoryHostPointerPropertiesEXT, %function
vkGetMemoryHostPointerPropertiesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #305
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceExternalBufferProperties
	.type vkGetPhysicalDeviceExternalBufferProperties, %function
vkGetPhysicalDeviceExternalBufferProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #306
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceExternalBufferPropertiesKHR
	.type vkGetPhysicalDeviceExternalBufferPropertiesKHR, %function
vkGetPhysicalDeviceExternalBufferPropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #307
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceExternalFenceProperties
	.type vkGetPhysicalDeviceExternalFenceProperties, %function
vkGetPhysicalDeviceExternalFenceProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #308
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceExternalFencePropertiesKHR
	.type vkGetPhysicalDeviceExternalFencePropertiesKHR, %function
vkGetPhysicalDeviceExternalFencePropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #309
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceExternalSemaphoreProperties
	.type vkGetPhysicalDeviceExternalSemaphoreProperties, %function
vkGetPhysicalDeviceExternalSemaphoreProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #310
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceExternalSemaphorePropertiesKHR
	.type vkGetPhysicalDeviceExternalSemaphorePropertiesKHR, %function
vkGetPhysicalDeviceExternalSemaphorePropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #311
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFeatures
	.type vkGetPhysicalDeviceFeatures, %function
vkGetPhysicalDeviceFeatures:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #312
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFeatures2
	.type vkGetPhysicalDeviceFeatures2, %function
vkGetPhysicalDeviceFeatures2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #313
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFeatures2KHR
	.type vkGetPhysicalDeviceFeatures2KHR, %function
vkGetPhysicalDeviceFeatures2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #314
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFormatProperties
	.type vkGetPhysicalDeviceFormatProperties, %function
vkGetPhysicalDeviceFormatProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #315
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFormatProperties2
	.type vkGetPhysicalDeviceFormatProperties2, %function
vkGetPhysicalDeviceFormatProperties2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #316
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFormatProperties2EPNS2_4base8BumpPoolEmP18Vk
	.type vkGetPhysicalDeviceFormatProperties2EPNS2_4base8BumpPoolEmP18Vk, %function
vkGetPhysicalDeviceFormatProperties2EPNS2_4base8BumpPoolEmP18Vk:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #317
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFormatProperties2EPNS_4base8BumpPoolEmP18VkP
	.type vkGetPhysicalDeviceFormatProperties2EPNS_4base8BumpPoolEmP18VkP, %function
vkGetPhysicalDeviceFormatProperties2EPNS_4base8BumpPoolEmP18VkP:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #318
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFormatProperties2KHR
	.type vkGetPhysicalDeviceFormatProperties2KHR, %function
vkGetPhysicalDeviceFormatProperties2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #319
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFormatPropertiesEPNS2_4base8BumpPoolEmP18VkP
	.type vkGetPhysicalDeviceFormatPropertiesEPNS2_4base8BumpPoolEmP18VkP, %function
vkGetPhysicalDeviceFormatPropertiesEPNS2_4base8BumpPoolEmP18VkP:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #320
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFormatPropertiesEPNS_4base8BumpPoolEmP18VkPh
	.type vkGetPhysicalDeviceFormatPropertiesEPNS_4base8BumpPoolEmP18VkPh, %function
vkGetPhysicalDeviceFormatPropertiesEPNS_4base8BumpPoolEmP18VkPh:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #321
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceImageFormatProperties
	.type vkGetPhysicalDeviceImageFormatProperties, %function
vkGetPhysicalDeviceImageFormatProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #322
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceImageFormatProperties2
	.type vkGetPhysicalDeviceImageFormatProperties2, %function
vkGetPhysicalDeviceImageFormatProperties2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #323
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceImageFormatProperties2KHR
	.type vkGetPhysicalDeviceImageFormatProperties2KHR, %function
vkGetPhysicalDeviceImageFormatProperties2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #324
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceMemoryProperties
	.type vkGetPhysicalDeviceMemoryProperties, %function
vkGetPhysicalDeviceMemoryProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #325
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceMemoryProperties2
	.type vkGetPhysicalDeviceMemoryProperties2, %function
vkGetPhysicalDeviceMemoryProperties2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #326
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceMemoryProperties2KHR
	.type vkGetPhysicalDeviceMemoryProperties2KHR, %function
vkGetPhysicalDeviceMemoryProperties2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #327
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDevicePresentRectanglesKHR
	.type vkGetPhysicalDevicePresentRectanglesKHR, %function
vkGetPhysicalDevicePresentRectanglesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #328
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceProperties
	.type vkGetPhysicalDeviceProperties, %function
vkGetPhysicalDeviceProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #329
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceProperties2
	.type vkGetPhysicalDeviceProperties2, %function
vkGetPhysicalDeviceProperties2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #330
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceProperties2KHR
	.type vkGetPhysicalDeviceProperties2KHR, %function
vkGetPhysicalDeviceProperties2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #331
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceQueueFamilyProperties
	.type vkGetPhysicalDeviceQueueFamilyProperties, %function
vkGetPhysicalDeviceQueueFamilyProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #332
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceQueueFamilyProperties2
	.type vkGetPhysicalDeviceQueueFamilyProperties2, %function
vkGetPhysicalDeviceQueueFamilyProperties2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #333
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceQueueFamilyProperties2KHR
	.type vkGetPhysicalDeviceQueueFamilyProperties2KHR, %function
vkGetPhysicalDeviceQueueFamilyProperties2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #334
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSparseImageFormatProperties
	.type vkGetPhysicalDeviceSparseImageFormatProperties, %function
vkGetPhysicalDeviceSparseImageFormatProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #335
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSparseImageFormatProperties2
	.type vkGetPhysicalDeviceSparseImageFormatProperties2, %function
vkGetPhysicalDeviceSparseImageFormatProperties2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #336
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSparseImageFormatProperties2KHR
	.type vkGetPhysicalDeviceSparseImageFormatProperties2KHR, %function
vkGetPhysicalDeviceSparseImageFormatProperties2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #337
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSurfaceCapabilitiesKHR
	.type vkGetPhysicalDeviceSurfaceCapabilitiesKHR, %function
vkGetPhysicalDeviceSurfaceCapabilitiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #338
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSurfaceFormatsKHR
	.type vkGetPhysicalDeviceSurfaceFormatsKHR, %function
vkGetPhysicalDeviceSurfaceFormatsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #339
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSurfacePresentModesKHR
	.type vkGetPhysicalDeviceSurfacePresentModesKHR, %function
vkGetPhysicalDeviceSurfacePresentModesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #340
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSurfaceSupportKHR
	.type vkGetPhysicalDeviceSurfaceSupportKHR, %function
vkGetPhysicalDeviceSurfaceSupportKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #341
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceToolProperties
	.type vkGetPhysicalDeviceToolProperties, %function
vkGetPhysicalDeviceToolProperties:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #342
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceToolPropertiesEXT
	.type vkGetPhysicalDeviceToolPropertiesEXT, %function
vkGetPhysicalDeviceToolPropertiesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #343
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPipelineCacheData
	.type vkGetPipelineCacheData, %function
vkGetPipelineCacheData:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #344
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPipelineExecutableInternalRepresentationsKHR
	.type vkGetPipelineExecutableInternalRepresentationsKHR, %function
vkGetPipelineExecutableInternalRepresentationsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #345
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPipelineExecutablePropertiesKHR
	.type vkGetPipelineExecutablePropertiesKHR, %function
vkGetPipelineExecutablePropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #346
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPipelineExecutableStatisticsKHR
	.type vkGetPipelineExecutableStatisticsKHR, %function
vkGetPipelineExecutableStatisticsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #347
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPrivateData
	.type vkGetPrivateData, %function
vkGetPrivateData:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #348
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPrivateDataEXT
	.type vkGetPrivateDataEXT, %function
vkGetPrivateDataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #349
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetQueryPoolResults
	.type vkGetQueryPoolResults, %function
vkGetQueryPoolResults:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #350
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetQueueCheckpointData2NV
	.type vkGetQueueCheckpointData2NV, %function
vkGetQueueCheckpointData2NV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #351
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetQueueCheckpointDataNV
	.type vkGetQueueCheckpointDataNV, %function
vkGetQueueCheckpointDataNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #352
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetRayTracingCaptureReplayShaderGroupHandlesKHR
	.type vkGetRayTracingCaptureReplayShaderGroupHandlesKHR, %function
vkGetRayTracingCaptureReplayShaderGroupHandlesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #353
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetRayTracingShaderGroupStackSizeKHR
	.type vkGetRayTracingShaderGroupStackSizeKHR, %function
vkGetRayTracingShaderGroupStackSizeKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #354
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetRenderAreaGranularity
	.type vkGetRenderAreaGranularity, %function
vkGetRenderAreaGranularity:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #355
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetRenderingAreaGranularity
	.type vkGetRenderingAreaGranularity, %function
vkGetRenderingAreaGranularity:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #356
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetRenderingAreaGranularityKHR
	.type vkGetRenderingAreaGranularityKHR, %function
vkGetRenderingAreaGranularityKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #357
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSemaphoreCounterValue
	.type vkGetSemaphoreCounterValue, %function
vkGetSemaphoreCounterValue:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #358
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSemaphoreFdKHR
	.type vkGetSemaphoreFdKHR, %function
vkGetSemaphoreFdKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #359
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSemaphoreGOOGLE
	.type vkGetSemaphoreGOOGLE, %function
vkGetSemaphoreGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #360
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSwapchainGrallocUsage2ANDROID
	.type vkGetSwapchainGrallocUsage2ANDROID, %function
vkGetSwapchainGrallocUsage2ANDROID:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #361
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSwapchainGrallocUsageANDROID
	.type vkGetSwapchainGrallocUsageANDROID, %function
vkGetSwapchainGrallocUsageANDROID:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #362
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSwapchainImagesKHR
	.type vkGetSwapchainImagesKHR, %function
vkGetSwapchainImagesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #363
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkImage
	.type vkImage, %function
vkImage:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #364
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkImageViews
	.type vkImageViews, %function
vkImageViews:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #365
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkImages
	.type vkImages, %function
vkImages:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #366
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkImportFenceFdKHR
	.type vkImportFenceFdKHR, %function
vkImportFenceFdKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #367
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkImportMemory
	.type vkImportMemory, %function
vkImportMemory:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #368
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkImportSemaphoreFdKHR
	.type vkImportSemaphoreFdKHR, %function
vkImportSemaphoreFdKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #369
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkInvalidateMappedMemoryRanges
	.type vkInvalidateMappedMemoryRanges, %function
vkInvalidateMappedMemoryRanges:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #370
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkMapMemory
	.type vkMapMemory, %function
vkMapMemory:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #371
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkMapMemory2
	.type vkMapMemory2, %function
vkMapMemory2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #372
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkMapMemoryIntoAddressSpaceGOOGLE
	.type vkMapMemoryIntoAddressSpaceGOOGLE, %function
vkMapMemoryIntoAddressSpaceGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #373
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkMergePipelineCaches
	.type vkMergePipelineCaches, %function
vkMergePipelineCaches:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #374
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueue
	.type vkQueue, %function
vkQueue:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #375
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueBeginDebugUtilsLabelEXT
	.type vkQueueBeginDebugUtilsLabelEXT, %function
vkQueueBeginDebugUtilsLabelEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #376
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueBindSparse
	.type vkQueueBindSparse, %function
vkQueueBindSparse:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #377
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueBindSparseAsyncGOOGLE
	.type vkQueueBindSparseAsyncGOOGLE, %function
vkQueueBindSparseAsyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #378
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueCommitDescriptorSetUpdatesGOOGLE
	.type vkQueueCommitDescriptorSetUpdatesGOOGLE, %function
vkQueueCommitDescriptorSetUpdatesGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #379
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueEndDebugUtilsLabelEXT
	.type vkQueueEndDebugUtilsLabelEXT, %function
vkQueueEndDebugUtilsLabelEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #380
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueFlushCommandsFromAuxMemoryGOOGLE
	.type vkQueueFlushCommandsFromAuxMemoryGOOGLE, %function
vkQueueFlushCommandsFromAuxMemoryGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #381
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueFlushCommandsGOOGLE
	.type vkQueueFlushCommandsGOOGLE, %function
vkQueueFlushCommandsGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #382
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueHostSyncGOOGLE
	.type vkQueueHostSyncGOOGLE, %function
vkQueueHostSyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #383
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueInsertDebugUtilsLabelEXT
	.type vkQueueInsertDebugUtilsLabelEXT, %function
vkQueueInsertDebugUtilsLabelEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #384
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueuePresentKHR
	.type vkQueuePresentKHR, %function
vkQueuePresentKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #385
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSignalReleaseImageANDROID
	.type vkQueueSignalReleaseImageANDROID, %function
vkQueueSignalReleaseImageANDROID:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #386
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSignalReleaseImageANDROIDAsyncGOOGLE
	.type vkQueueSignalReleaseImageANDROIDAsyncGOOGLE, %function
vkQueueSignalReleaseImageANDROIDAsyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #387
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSignalReleaseImageANDROIDEPNS1_11VkEmulationEPNS1_14Vulk
	.type vkQueueSignalReleaseImageANDROIDEPNS1_11VkEmulationEPNS1_14Vulk, %function
vkQueueSignalReleaseImageANDROIDEPNS1_11VkEmulationEPNS1_14Vulk:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #388
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSignalReleaseImageANDROIDEPNS4_11VkEmulationEPNS4_14Vulk
	.type vkQueueSignalReleaseImageANDROIDEPNS4_11VkEmulationEPNS4_14Vulk, %function
vkQueueSignalReleaseImageANDROIDEPNS4_11VkEmulationEPNS4_14Vulk:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #389
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSubmit
	.type vkQueueSubmit, %function
vkQueueSubmit:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #390
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSubmit2
	.type vkQueueSubmit2, %function
vkQueueSubmit2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #391
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSubmit2KHR
	.type vkQueueSubmit2KHR, %function
vkQueueSubmit2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #392
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSubmitAsync2GOOGLE
	.type vkQueueSubmitAsync2GOOGLE, %function
vkQueueSubmitAsync2GOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #393
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSubmitAsyncGOOGLE
	.type vkQueueSubmitAsyncGOOGLE, %function
vkQueueSubmitAsyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #394
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueWaitIdle
	.type vkQueueWaitIdle, %function
vkQueueWaitIdle:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #395
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueWaitIdleAsyncGOOGLE
	.type vkQueueWaitIdleAsyncGOOGLE, %function
vkQueueWaitIdleAsyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #396
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkReleaseSwapchainImagesEXT
	.type vkReleaseSwapchainImagesEXT, %function
vkReleaseSwapchainImagesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #397
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkRenderPasses
	.type vkRenderPasses, %function
vkRenderPasses:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #398
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkResetCommandBuffer
	.type vkResetCommandBuffer, %function
vkResetCommandBuffer:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #399
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkResetCommandBufferAsyncGOOGLE
	.type vkResetCommandBufferAsyncGOOGLE, %function
vkResetCommandBufferAsyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #400
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkResetCommandPool
	.type vkResetCommandPool, %function
vkResetCommandPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #401
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkResetDescriptorPool
	.type vkResetDescriptorPool, %function
vkResetDescriptorPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #402
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkResetEvent
	.type vkResetEvent, %function
vkResetEvent:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #403
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkResetFences
	.type vkResetFences, %function
vkResetFences:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #404
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkResetQueryPool
	.type vkResetQueryPool, %function
vkResetQueryPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #405
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetDebugMetadataAsyncGOOGLE
	.type vkSetDebugMetadataAsyncGOOGLE, %function
vkSetDebugMetadataAsyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #406
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetDebugUtilsObjectNameEXT
	.type vkSetDebugUtilsObjectNameEXT, %function
vkSetDebugUtilsObjectNameEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #407
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetDebugUtilsObjectTagEXT
	.type vkSetDebugUtilsObjectTagEXT, %function
vkSetDebugUtilsObjectTagEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #408
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetEvent
	.type vkSetEvent, %function
vkSetEvent:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #409
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetPrivateData
	.type vkSetPrivateData, %function
vkSetPrivateData:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #410
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetPrivateDataEXT
	.type vkSetPrivateDataEXT, %function
vkSetPrivateDataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #411
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSignalSemaphore
	.type vkSignalSemaphore, %function
vkSignalSemaphore:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #412
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSubmitDebugUtilsMessageEXT
	.type vkSubmitDebugUtilsMessageEXT, %function
vkSubmitDebugUtilsMessageEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #413
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSwapChain
	.type vkSwapChain, %function
vkSwapChain:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #414
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkTraceAsyncGOOGLE
	.type vkTraceAsyncGOOGLE, %function
vkTraceAsyncGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #415
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkTransitionImageLayout
	.type vkTransitionImageLayout, %function
vkTransitionImageLayout:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #416
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkTransitionImageLayoutEXT
	.type vkTransitionImageLayoutEXT, %function
vkTransitionImageLayoutEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #417
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkTrimCommandPool
	.type vkTrimCommandPool, %function
vkTrimCommandPool:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #418
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkTrimCommandPoolKHR
	.type vkTrimCommandPoolKHR, %function
vkTrimCommandPoolKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #419
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUnmapMemory
	.type vkUnmapMemory, %function
vkUnmapMemory:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #420
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUnmapMemory2
	.type vkUnmapMemory2, %function
vkUnmapMemory2:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #421
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUpdateDescriptorSetWithTemplate
	.type vkUpdateDescriptorSetWithTemplate, %function
vkUpdateDescriptorSetWithTemplate:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #422
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUpdateDescriptorSetWithTemplateKHR
	.type vkUpdateDescriptorSetWithTemplateKHR, %function
vkUpdateDescriptorSetWithTemplateKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #423
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUpdateDescriptorSetWithTemplateSized2GOOGLE
	.type vkUpdateDescriptorSetWithTemplateSized2GOOGLE, %function
vkUpdateDescriptorSetWithTemplateSized2GOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #424
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUpdateDescriptorSetWithTemplateSizedGOOGLE
	.type vkUpdateDescriptorSetWithTemplateSizedGOOGLE, %function
vkUpdateDescriptorSetWithTemplateSizedGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #425
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUpdateDescriptorSets
	.type vkUpdateDescriptorSets, %function
vkUpdateDescriptorSets:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #426
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUpdateDescriptorSetsImpl
	.type vkUpdateDescriptorSetsImpl, %function
vkUpdateDescriptorSetsImpl:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #427
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkWaitForFences
	.type vkWaitForFences, %function
vkWaitForFences:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #428
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkWaitSemaphores
	.type vkWaitSemaphores, %function
vkWaitSemaphores:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	mov w0, #429
	bl nbv_resolve
	mov x16, x0
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
