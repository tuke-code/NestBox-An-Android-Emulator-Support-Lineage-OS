	.text
	.globl vkAcquireDrmDisplayEXT
	.type vkAcquireDrmDisplayEXT, %function
vkAcquireDrmDisplayEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #0
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkAcquireImageANDROID
	.type vkAcquireImageANDROID, %function
vkAcquireImageANDROID:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #1
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #2
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #3
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkAcquirePerformanceConfigurationINTEL
	.type vkAcquirePerformanceConfigurationINTEL, %function
vkAcquirePerformanceConfigurationINTEL:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #4
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkAcquireProfilingLockKHR
	.type vkAcquireProfilingLockKHR, %function
vkAcquireProfilingLockKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #5
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #6
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #7
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #8
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #9
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #10
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBindAccelerationStructureMemoryNV
	.type vkBindAccelerationStructureMemoryNV, %function
vkBindAccelerationStructureMemoryNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #11
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #12
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #13
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #14
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #15
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #16
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #17
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBindOpticalFlowSessionImageNV
	.type vkBindOpticalFlowSessionImageNV, %function
vkBindOpticalFlowSessionImageNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #18
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBindVideoSessionMemoryKHR
	.type vkBindVideoSessionMemoryKHR, %function
vkBindVideoSessionMemoryKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #19
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBuildAccelerationStructuresKHR
	.type vkBuildAccelerationStructuresKHR, %function
vkBuildAccelerationStructuresKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #20
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkBuildMicromapsEXT
	.type vkBuildMicromapsEXT, %function
vkBuildMicromapsEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #21
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginConditionalRenderingEXT
	.type vkCmdBeginConditionalRenderingEXT, %function
vkCmdBeginConditionalRenderingEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #22
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #23
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #24
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #25
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #26
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #27
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #28
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #29
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #30
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #31
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBeginVideoCodingKHR
	.type vkCmdBeginVideoCodingKHR, %function
vkCmdBeginVideoCodingKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #32
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindDescriptorBufferEmbeddedSamplers2EXT
	.type vkCmdBindDescriptorBufferEmbeddedSamplers2EXT, %function
vkCmdBindDescriptorBufferEmbeddedSamplers2EXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #33
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindDescriptorBufferEmbeddedSamplersEXT
	.type vkCmdBindDescriptorBufferEmbeddedSamplersEXT, %function
vkCmdBindDescriptorBufferEmbeddedSamplersEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #34
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindDescriptorBuffersEXT
	.type vkCmdBindDescriptorBuffersEXT, %function
vkCmdBindDescriptorBuffersEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #35
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #36
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #37
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindDescriptorSets2KHR
	.type vkCmdBindDescriptorSets2KHR, %function
vkCmdBindDescriptorSets2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #38
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #39
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #40
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #41
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindInvocationMaskHUAWEI
	.type vkCmdBindInvocationMaskHUAWEI, %function
vkCmdBindInvocationMaskHUAWEI:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #42
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #43
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindPipelineShaderGroupNV
	.type vkCmdBindPipelineShaderGroupNV, %function
vkCmdBindPipelineShaderGroupNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #44
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindShadersEXT
	.type vkCmdBindShadersEXT, %function
vkCmdBindShadersEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #45
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBindShadingRateImageNV
	.type vkCmdBindShadingRateImageNV, %function
vkCmdBindShadingRateImageNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #46
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #47
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #48
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #49
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #50
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #51
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #52
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #53
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBuildAccelerationStructureNV
	.type vkCmdBuildAccelerationStructureNV, %function
vkCmdBuildAccelerationStructureNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #54
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBuildAccelerationStructuresIndirectKHR
	.type vkCmdBuildAccelerationStructuresIndirectKHR, %function
vkCmdBuildAccelerationStructuresIndirectKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #55
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBuildAccelerationStructuresKHR
	.type vkCmdBuildAccelerationStructuresKHR, %function
vkCmdBuildAccelerationStructuresKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #56
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdBuildMicromapsEXT
	.type vkCmdBuildMicromapsEXT, %function
vkCmdBuildMicromapsEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #57
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #58
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #59
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #60
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdControlVideoCodingKHR
	.type vkCmdControlVideoCodingKHR, %function
vkCmdControlVideoCodingKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #61
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyAccelerationStructureKHR
	.type vkCmdCopyAccelerationStructureKHR, %function
vkCmdCopyAccelerationStructureKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #62
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyAccelerationStructureNV
	.type vkCmdCopyAccelerationStructureNV, %function
vkCmdCopyAccelerationStructureNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #63
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyAccelerationStructureToMemoryKHR
	.type vkCmdCopyAccelerationStructureToMemoryKHR, %function
vkCmdCopyAccelerationStructureToMemoryKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #64
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #65
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #66
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #67
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #68
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #69
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #70
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #71
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #72
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #73
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #74
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #75
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #76
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #77
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #78
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #79
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #80
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #81
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyMemoryIndirectNV
	.type vkCmdCopyMemoryIndirectNV, %function
vkCmdCopyMemoryIndirectNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #82
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyMemoryToAccelerationStructureKHR
	.type vkCmdCopyMemoryToAccelerationStructureKHR, %function
vkCmdCopyMemoryToAccelerationStructureKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #83
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyMemoryToImageIndirectNV
	.type vkCmdCopyMemoryToImageIndirectNV, %function
vkCmdCopyMemoryToImageIndirectNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #84
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyMemoryToMicromapEXT
	.type vkCmdCopyMemoryToMicromapEXT, %function
vkCmdCopyMemoryToMicromapEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #85
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyMicromapEXT
	.type vkCmdCopyMicromapEXT, %function
vkCmdCopyMicromapEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #86
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCopyMicromapToMemoryEXT
	.type vkCmdCopyMicromapToMemoryEXT, %function
vkCmdCopyMicromapToMemoryEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #87
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #88
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCuLaunchKernelNVX
	.type vkCmdCuLaunchKernelNVX, %function
vkCmdCuLaunchKernelNVX:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #89
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdCudaLaunchKernelNV
	.type vkCmdCudaLaunchKernelNV, %function
vkCmdCudaLaunchKernelNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #90
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDebugMarkerBeginEXT
	.type vkCmdDebugMarkerBeginEXT, %function
vkCmdDebugMarkerBeginEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #91
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDebugMarkerEndEXT
	.type vkCmdDebugMarkerEndEXT, %function
vkCmdDebugMarkerEndEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #92
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDebugMarkerInsertEXT
	.type vkCmdDebugMarkerInsertEXT, %function
vkCmdDebugMarkerInsertEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #93
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDecodeVideoKHR
	.type vkCmdDecodeVideoKHR, %function
vkCmdDecodeVideoKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #94
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDecompressMemoryIndirectCountNV
	.type vkCmdDecompressMemoryIndirectCountNV, %function
vkCmdDecompressMemoryIndirectCountNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #95
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDecompressMemoryNV
	.type vkCmdDecompressMemoryNV, %function
vkCmdDecompressMemoryNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #96
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #97
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #98
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDispatchBaseKHR
	.type vkCmdDispatchBaseKHR, %function
vkCmdDispatchBaseKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #99
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #100
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #101
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawClusterHUAWEI
	.type vkCmdDrawClusterHUAWEI, %function
vkCmdDrawClusterHUAWEI:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #102
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawClusterIndirectHUAWEI
	.type vkCmdDrawClusterIndirectHUAWEI, %function
vkCmdDrawClusterIndirectHUAWEI:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #103
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #104
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #105
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #106
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndexedIndirectCountAMD
	.type vkCmdDrawIndexedIndirectCountAMD, %function
vkCmdDrawIndexedIndirectCountAMD:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #107
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndexedIndirectCountKHR
	.type vkCmdDrawIndexedIndirectCountKHR, %function
vkCmdDrawIndexedIndirectCountKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #108
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #109
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #110
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #111
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndirectCountAMD
	.type vkCmdDrawIndirectCountAMD, %function
vkCmdDrawIndirectCountAMD:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #112
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawIndirectCountKHR
	.type vkCmdDrawIndirectCountKHR, %function
vkCmdDrawIndirectCountKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #113
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawMeshTasksEXT
	.type vkCmdDrawMeshTasksEXT, %function
vkCmdDrawMeshTasksEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #114
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawMeshTasksIndirectCountEXT
	.type vkCmdDrawMeshTasksIndirectCountEXT, %function
vkCmdDrawMeshTasksIndirectCountEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #115
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawMeshTasksIndirectCountNV
	.type vkCmdDrawMeshTasksIndirectCountNV, %function
vkCmdDrawMeshTasksIndirectCountNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #116
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawMeshTasksIndirectEXT
	.type vkCmdDrawMeshTasksIndirectEXT, %function
vkCmdDrawMeshTasksIndirectEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #117
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawMeshTasksIndirectNV
	.type vkCmdDrawMeshTasksIndirectNV, %function
vkCmdDrawMeshTasksIndirectNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #118
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawMeshTasksNV
	.type vkCmdDrawMeshTasksNV, %function
vkCmdDrawMeshTasksNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #119
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawMultiEXT
	.type vkCmdDrawMultiEXT, %function
vkCmdDrawMultiEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #120
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdDrawMultiIndexedEXT
	.type vkCmdDrawMultiIndexedEXT, %function
vkCmdDrawMultiIndexedEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #121
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEncodeVideoKHR
	.type vkCmdEncodeVideoKHR, %function
vkCmdEncodeVideoKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #122
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndConditionalRenderingEXT
	.type vkCmdEndConditionalRenderingEXT, %function
vkCmdEndConditionalRenderingEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #123
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #124
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #125
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #126
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #127
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #128
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #129
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #130
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #131
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #132
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdEndVideoCodingKHR
	.type vkCmdEndVideoCodingKHR, %function
vkCmdEndVideoCodingKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #133
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #134
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdExecuteGeneratedCommandsNV
	.type vkCmdExecuteGeneratedCommandsNV, %function
vkCmdExecuteGeneratedCommandsNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #135
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #136
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #137
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #138
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #139
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #140
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdOpticalFlowExecuteNV
	.type vkCmdOpticalFlowExecuteNV, %function
vkCmdOpticalFlowExecuteNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #141
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #142
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #143
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #144
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPreprocessGeneratedCommandsNV
	.type vkCmdPreprocessGeneratedCommandsNV, %function
vkCmdPreprocessGeneratedCommandsNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #145
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #146
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #147
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushConstants2KHR
	.type vkCmdPushConstants2KHR, %function
vkCmdPushConstants2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #148
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #149
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #150
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushDescriptorSet2KHR
	.type vkCmdPushDescriptorSet2KHR, %function
vkCmdPushDescriptorSet2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #151
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushDescriptorSetKHR
	.type vkCmdPushDescriptorSetKHR, %function
vkCmdPushDescriptorSetKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #152
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #153
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #154
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushDescriptorSetWithTemplate2KHR
	.type vkCmdPushDescriptorSetWithTemplate2KHR, %function
vkCmdPushDescriptorSetWithTemplate2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #155
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdPushDescriptorSetWithTemplateKHR
	.type vkCmdPushDescriptorSetWithTemplateKHR, %function
vkCmdPushDescriptorSetWithTemplateKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #156
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #157
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #158
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #159
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #160
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #161
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #162
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #163
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetAlphaToCoverageEnableEXT
	.type vkCmdSetAlphaToCoverageEnableEXT, %function
vkCmdSetAlphaToCoverageEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #164
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetAlphaToOneEnableEXT
	.type vkCmdSetAlphaToOneEnableEXT, %function
vkCmdSetAlphaToOneEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #165
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetAttachmentFeedbackLoopEnableEXT
	.type vkCmdSetAttachmentFeedbackLoopEnableEXT, %function
vkCmdSetAttachmentFeedbackLoopEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #166
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #167
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #168
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCoarseSampleOrderNV
	.type vkCmdSetCoarseSampleOrderNV, %function
vkCmdSetCoarseSampleOrderNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #169
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetColorBlendAdvancedEXT
	.type vkCmdSetColorBlendAdvancedEXT, %function
vkCmdSetColorBlendAdvancedEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #170
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetColorBlendEnableEXT
	.type vkCmdSetColorBlendEnableEXT, %function
vkCmdSetColorBlendEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #171
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetColorBlendEquationEXT
	.type vkCmdSetColorBlendEquationEXT, %function
vkCmdSetColorBlendEquationEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #172
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #173
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetColorWriteMaskEXT
	.type vkCmdSetColorWriteMaskEXT, %function
vkCmdSetColorWriteMaskEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #174
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetConservativeRasterizationModeEXT
	.type vkCmdSetConservativeRasterizationModeEXT, %function
vkCmdSetConservativeRasterizationModeEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #175
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCoverageModulationModeNV
	.type vkCmdSetCoverageModulationModeNV, %function
vkCmdSetCoverageModulationModeNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #176
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCoverageModulationTableEnableNV
	.type vkCmdSetCoverageModulationTableEnableNV, %function
vkCmdSetCoverageModulationTableEnableNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #177
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCoverageModulationTableNV
	.type vkCmdSetCoverageModulationTableNV, %function
vkCmdSetCoverageModulationTableNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #178
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCoverageReductionModeNV
	.type vkCmdSetCoverageReductionModeNV, %function
vkCmdSetCoverageReductionModeNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #179
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCoverageToColorEnableNV
	.type vkCmdSetCoverageToColorEnableNV, %function
vkCmdSetCoverageToColorEnableNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #180
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetCoverageToColorLocationNV
	.type vkCmdSetCoverageToColorLocationNV, %function
vkCmdSetCoverageToColorLocationNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #181
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #182
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #183
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #184
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthBias2EXT
	.type vkCmdSetDepthBias2EXT, %function
vkCmdSetDepthBias2EXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #185
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #186
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #187
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #188
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #189
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #190
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthClampEnableEXT
	.type vkCmdSetDepthClampEnableEXT, %function
vkCmdSetDepthClampEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #191
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthClipEnableEXT
	.type vkCmdSetDepthClipEnableEXT, %function
vkCmdSetDepthClipEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #192
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDepthClipNegativeOneToOneEXT
	.type vkCmdSetDepthClipNegativeOneToOneEXT, %function
vkCmdSetDepthClipNegativeOneToOneEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #193
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #194
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #195
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #196
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #197
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #198
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #199
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDescriptorBufferOffsets2EXT
	.type vkCmdSetDescriptorBufferOffsets2EXT, %function
vkCmdSetDescriptorBufferOffsets2EXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #200
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDescriptorBufferOffsetsEXT
	.type vkCmdSetDescriptorBufferOffsetsEXT, %function
vkCmdSetDescriptorBufferOffsetsEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #201
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #202
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDeviceMaskKHR
	.type vkCmdSetDeviceMaskKHR, %function
vkCmdSetDeviceMaskKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #203
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDiscardRectangleEXT
	.type vkCmdSetDiscardRectangleEXT, %function
vkCmdSetDiscardRectangleEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #204
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDiscardRectangleEnableEXT
	.type vkCmdSetDiscardRectangleEnableEXT, %function
vkCmdSetDiscardRectangleEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #205
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetDiscardRectangleModeEXT
	.type vkCmdSetDiscardRectangleModeEXT, %function
vkCmdSetDiscardRectangleModeEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #206
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #207
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #208
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #209
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetExclusiveScissorEnableNV
	.type vkCmdSetExclusiveScissorEnableNV, %function
vkCmdSetExclusiveScissorEnableNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #210
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetExclusiveScissorNV
	.type vkCmdSetExclusiveScissorNV, %function
vkCmdSetExclusiveScissorNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #211
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetExtraPrimitiveOverestimationSizeEXT
	.type vkCmdSetExtraPrimitiveOverestimationSizeEXT, %function
vkCmdSetExtraPrimitiveOverestimationSizeEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #212
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetFragmentShadingRateEnumNV
	.type vkCmdSetFragmentShadingRateEnumNV, %function
vkCmdSetFragmentShadingRateEnumNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #213
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetFragmentShadingRateKHR
	.type vkCmdSetFragmentShadingRateKHR, %function
vkCmdSetFragmentShadingRateKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #214
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #215
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #216
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetLineRasterizationModeEXT
	.type vkCmdSetLineRasterizationModeEXT, %function
vkCmdSetLineRasterizationModeEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #217
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #218
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #219
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetLineStippleEnableEXT
	.type vkCmdSetLineStippleEnableEXT, %function
vkCmdSetLineStippleEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #220
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #221
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #222
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #223
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetLogicOpEnableEXT
	.type vkCmdSetLogicOpEnableEXT, %function
vkCmdSetLogicOpEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #224
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #225
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetPerformanceMarkerINTEL
	.type vkCmdSetPerformanceMarkerINTEL, %function
vkCmdSetPerformanceMarkerINTEL:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #226
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetPerformanceOverrideINTEL
	.type vkCmdSetPerformanceOverrideINTEL, %function
vkCmdSetPerformanceOverrideINTEL:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #227
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetPerformanceStreamMarkerINTEL
	.type vkCmdSetPerformanceStreamMarkerINTEL, %function
vkCmdSetPerformanceStreamMarkerINTEL:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #228
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetPolygonModeEXT
	.type vkCmdSetPolygonModeEXT, %function
vkCmdSetPolygonModeEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #229
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #230
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #231
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #232
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #233
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetProvokingVertexModeEXT
	.type vkCmdSetProvokingVertexModeEXT, %function
vkCmdSetProvokingVertexModeEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #234
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetRasterizationSamplesEXT
	.type vkCmdSetRasterizationSamplesEXT, %function
vkCmdSetRasterizationSamplesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #235
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetRasterizationStreamEXT
	.type vkCmdSetRasterizationStreamEXT, %function
vkCmdSetRasterizationStreamEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #236
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #237
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #238
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #239
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #240
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #241
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetRepresentativeFragmentTestEnableNV
	.type vkCmdSetRepresentativeFragmentTestEnableNV, %function
vkCmdSetRepresentativeFragmentTestEnableNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #242
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetSampleLocationsEXT
	.type vkCmdSetSampleLocationsEXT, %function
vkCmdSetSampleLocationsEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #243
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetSampleLocationsEnableEXT
	.type vkCmdSetSampleLocationsEnableEXT, %function
vkCmdSetSampleLocationsEnableEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #244
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetSampleMaskEXT
	.type vkCmdSetSampleMaskEXT, %function
vkCmdSetSampleMaskEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #245
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #246
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #247
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #248
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetShadingRateImageEnableNV
	.type vkCmdSetShadingRateImageEnableNV, %function
vkCmdSetShadingRateImageEnableNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #249
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #250
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #251
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #252
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #253
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #254
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #255
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #256
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetTessellationDomainOriginEXT
	.type vkCmdSetTessellationDomainOriginEXT, %function
vkCmdSetTessellationDomainOriginEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #257
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetVertexInputEXT
	.type vkCmdSetVertexInputEXT, %function
vkCmdSetVertexInputEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #258
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #259
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetViewportShadingRatePaletteNV
	.type vkCmdSetViewportShadingRatePaletteNV, %function
vkCmdSetViewportShadingRatePaletteNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #260
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetViewportSwizzleNV
	.type vkCmdSetViewportSwizzleNV, %function
vkCmdSetViewportSwizzleNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #261
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetViewportWScalingEnableNV
	.type vkCmdSetViewportWScalingEnableNV, %function
vkCmdSetViewportWScalingEnableNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #262
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSetViewportWScalingNV
	.type vkCmdSetViewportWScalingNV, %function
vkCmdSetViewportWScalingNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #263
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #264
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #265
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdSubpassShadingHUAWEI
	.type vkCmdSubpassShadingHUAWEI, %function
vkCmdSubpassShadingHUAWEI:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #266
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdTraceRaysIndirect2KHR
	.type vkCmdTraceRaysIndirect2KHR, %function
vkCmdTraceRaysIndirect2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #267
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #268
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #269
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdTraceRaysNV
	.type vkCmdTraceRaysNV, %function
vkCmdTraceRaysNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #270
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #271
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdUpdatePipelineIndirectBufferNV
	.type vkCmdUpdatePipelineIndirectBufferNV, %function
vkCmdUpdatePipelineIndirectBufferNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #272
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #273
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #274
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #275
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWriteAccelerationStructuresPropertiesKHR
	.type vkCmdWriteAccelerationStructuresPropertiesKHR, %function
vkCmdWriteAccelerationStructuresPropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #276
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWriteAccelerationStructuresPropertiesNV
	.type vkCmdWriteAccelerationStructuresPropertiesNV, %function
vkCmdWriteAccelerationStructuresPropertiesNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #277
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWriteBufferMarker2AMD
	.type vkCmdWriteBufferMarker2AMD, %function
vkCmdWriteBufferMarker2AMD:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #278
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWriteBufferMarkerAMD
	.type vkCmdWriteBufferMarkerAMD, %function
vkCmdWriteBufferMarkerAMD:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #279
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCmdWriteMicromapsPropertiesEXT
	.type vkCmdWriteMicromapsPropertiesEXT, %function
vkCmdWriteMicromapsPropertiesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #280
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #281
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #282
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #283
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #284
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #285
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #286
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #287
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCompileDeferredNV
	.type vkCompileDeferredNV, %function
vkCompileDeferredNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #288
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyAccelerationStructureKHR
	.type vkCopyAccelerationStructureKHR, %function
vkCopyAccelerationStructureKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #289
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyAccelerationStructureToMemoryKHR
	.type vkCopyAccelerationStructureToMemoryKHR, %function
vkCopyAccelerationStructureToMemoryKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #290
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #291
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #292
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #293
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #294
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyMemoryToAccelerationStructureKHR
	.type vkCopyMemoryToAccelerationStructureKHR, %function
vkCopyMemoryToAccelerationStructureKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #295
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #296
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #297
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyMemoryToMicromapEXT
	.type vkCopyMemoryToMicromapEXT, %function
vkCopyMemoryToMicromapEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #298
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyMicromapEXT
	.type vkCopyMicromapEXT, %function
vkCopyMicromapEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #299
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCopyMicromapToMemoryEXT
	.type vkCopyMicromapToMemoryEXT, %function
vkCopyMicromapToMemoryEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #300
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateAccelerationStructureKHR
	.type vkCreateAccelerationStructureKHR, %function
vkCreateAccelerationStructureKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #301
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateAccelerationStructureNV
	.type vkCreateAccelerationStructureNV, %function
vkCreateAccelerationStructureNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #302
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #303
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #304
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #305
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #306
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #307
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateCuFunctionNVX
	.type vkCreateCuFunctionNVX, %function
vkCreateCuFunctionNVX:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #308
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateCuModuleNVX
	.type vkCreateCuModuleNVX, %function
vkCreateCuModuleNVX:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #309
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateCudaFunctionNV
	.type vkCreateCudaFunctionNV, %function
vkCreateCudaFunctionNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #310
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateCudaModuleNV
	.type vkCreateCudaModuleNV, %function
vkCreateCudaModuleNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #311
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #312
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #313
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDeferredOperationKHR
	.type vkCreateDeferredOperationKHR, %function
vkCreateDeferredOperationKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #314
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #315
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #316
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #317
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #318
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #319
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDisplayModeKHR
	.type vkCreateDisplayModeKHR, %function
vkCreateDisplayModeKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #320
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateDisplayPlaneSurfaceKHR
	.type vkCreateDisplayPlaneSurfaceKHR, %function
vkCreateDisplayPlaneSurfaceKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #321
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #322
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #323
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #324
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #325
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateHeadlessSurfaceEXT
	.type vkCreateHeadlessSurfaceEXT, %function
vkCreateHeadlessSurfaceEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #326
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #327
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #328
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #329
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateIndirectCommandsLayoutNV
	.type vkCreateIndirectCommandsLayoutNV, %function
vkCreateIndirectCommandsLayoutNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #330
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #331
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #332
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #333
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateMicromapEXT
	.type vkCreateMicromapEXT, %function
vkCreateMicromapEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #334
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateOpticalFlowSessionNV
	.type vkCreateOpticalFlowSessionNV, %function
vkCreateOpticalFlowSessionNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #335
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #336
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #337
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #338
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #339
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #340
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #341
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateRayTracingPipelinesNV
	.type vkCreateRayTracingPipelinesNV, %function
vkCreateRayTracingPipelinesNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #342
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #343
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #344
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #345
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #346
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #347
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #348
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #349
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #350
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateShadersEXT
	.type vkCreateShadersEXT, %function
vkCreateShadersEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #351
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateSharedSwapchainsKHR
	.type vkCreateSharedSwapchainsKHR, %function
vkCreateSharedSwapchainsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #352
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #353
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateValidationCacheEXT
	.type vkCreateValidationCacheEXT, %function
vkCreateValidationCacheEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #354
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateVideoSessionKHR
	.type vkCreateVideoSessionKHR, %function
vkCreateVideoSessionKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #355
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkCreateVideoSessionParametersKHR
	.type vkCreateVideoSessionParametersKHR, %function
vkCreateVideoSessionParametersKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #356
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDebugMarkerSetObjectNameEXT
	.type vkDebugMarkerSetObjectNameEXT, %function
vkDebugMarkerSetObjectNameEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #357
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDebugMarkerSetObjectTagEXT
	.type vkDebugMarkerSetObjectTagEXT, %function
vkDebugMarkerSetObjectTagEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #358
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #359
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDeferredOperationJoinKHR
	.type vkDeferredOperationJoinKHR, %function
vkDeferredOperationJoinKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #360
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyAccelerationStructureKHR
	.type vkDestroyAccelerationStructureKHR, %function
vkDestroyAccelerationStructureKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #361
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyAccelerationStructureNV
	.type vkDestroyAccelerationStructureNV, %function
vkDestroyAccelerationStructureNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #362
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #363
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #364
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #365
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyCuFunctionNVX
	.type vkDestroyCuFunctionNVX, %function
vkDestroyCuFunctionNVX:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #366
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyCuModuleNVX
	.type vkDestroyCuModuleNVX, %function
vkDestroyCuModuleNVX:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #367
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyCudaFunctionNV
	.type vkDestroyCudaFunctionNV, %function
vkDestroyCudaFunctionNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #368
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyCudaModuleNV
	.type vkDestroyCudaModuleNV, %function
vkDestroyCudaModuleNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #369
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #370
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #371
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyDeferredOperationKHR
	.type vkDestroyDeferredOperationKHR, %function
vkDestroyDeferredOperationKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #372
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #373
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #374
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #375
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #376
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #377
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #378
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #379
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #380
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #381
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #382
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyIndirectCommandsLayoutNV
	.type vkDestroyIndirectCommandsLayoutNV, %function
vkDestroyIndirectCommandsLayoutNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #383
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #384
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyMicromapEXT
	.type vkDestroyMicromapEXT, %function
vkDestroyMicromapEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #385
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyOpticalFlowSessionNV
	.type vkDestroyOpticalFlowSessionNV, %function
vkDestroyOpticalFlowSessionNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #386
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #387
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #388
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #389
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #390
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #391
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #392
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #393
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #394
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #395
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #396
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #397
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyShaderEXT
	.type vkDestroyShaderEXT, %function
vkDestroyShaderEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #398
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #399
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #400
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #401
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyValidationCacheEXT
	.type vkDestroyValidationCacheEXT, %function
vkDestroyValidationCacheEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #402
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyVideoSessionKHR
	.type vkDestroyVideoSessionKHR, %function
vkDestroyVideoSessionKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #403
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDestroyVideoSessionParametersKHR
	.type vkDestroyVideoSessionParametersKHR, %function
vkDestroyVideoSessionParametersKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #404
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #405
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #406
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkDisplayPowerControlEXT
	.type vkDisplayPowerControlEXT, %function
vkDisplayPowerControlEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #407
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #408
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #409
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #410
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #411
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #412
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #413
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #414
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #415
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEnumeratePhysicalDeviceGroupsKHR
	.type vkEnumeratePhysicalDeviceGroupsKHR, %function
vkEnumeratePhysicalDeviceGroupsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #416
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkEnumeratePhysicalDeviceQueueFamilyPerformanceQueryCountersKHR
	.type vkEnumeratePhysicalDeviceQueueFamilyPerformanceQueryCountersKHR, %function
vkEnumeratePhysicalDeviceQueueFamilyPerformanceQueryCountersKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #417
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #418
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #419
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #420
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #421
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #422
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #423
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #424
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #425
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #426
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetAccelerationStructureBuildSizesKHR
	.type vkGetAccelerationStructureBuildSizesKHR, %function
vkGetAccelerationStructureBuildSizesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #427
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetAccelerationStructureDeviceAddressKHR
	.type vkGetAccelerationStructureDeviceAddressKHR, %function
vkGetAccelerationStructureDeviceAddressKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #428
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetAccelerationStructureHandleNV
	.type vkGetAccelerationStructureHandleNV, %function
vkGetAccelerationStructureHandleNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #429
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetAccelerationStructureMemoryRequirementsNV
	.type vkGetAccelerationStructureMemoryRequirementsNV, %function
vkGetAccelerationStructureMemoryRequirementsNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #430
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetAccelerationStructureOpaqueCaptureDescriptorDataEXT
	.type vkGetAccelerationStructureOpaqueCaptureDescriptorDataEXT, %function
vkGetAccelerationStructureOpaqueCaptureDescriptorDataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #431
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #432
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #433
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #434
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #435
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBufferDeviceAddressEXT
	.type vkGetBufferDeviceAddressEXT, %function
vkGetBufferDeviceAddressEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #436
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #437
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #438
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #439
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #440
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #441
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #442
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetBufferOpaqueCaptureDescriptorDataEXT
	.type vkGetBufferOpaqueCaptureDescriptorDataEXT, %function
vkGetBufferOpaqueCaptureDescriptorDataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #443
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetCalibratedTimestampsEXT
	.type vkGetCalibratedTimestampsEXT, %function
vkGetCalibratedTimestampsEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #444
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetCalibratedTimestampsKHR
	.type vkGetCalibratedTimestampsKHR, %function
vkGetCalibratedTimestampsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #445
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetCudaModuleCacheNV
	.type vkGetCudaModuleCacheNV, %function
vkGetCudaModuleCacheNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #446
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeferredOperationMaxConcurrencyKHR
	.type vkGetDeferredOperationMaxConcurrencyKHR, %function
vkGetDeferredOperationMaxConcurrencyKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #447
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeferredOperationResultKHR
	.type vkGetDeferredOperationResultKHR, %function
vkGetDeferredOperationResultKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #448
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDescriptorEXT
	.type vkGetDescriptorEXT, %function
vkGetDescriptorEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #449
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDescriptorSetHostMappingVALVE
	.type vkGetDescriptorSetHostMappingVALVE, %function
vkGetDescriptorSetHostMappingVALVE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #450
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDescriptorSetLayoutBindingOffsetEXT
	.type vkGetDescriptorSetLayoutBindingOffsetEXT, %function
vkGetDescriptorSetLayoutBindingOffsetEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #451
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDescriptorSetLayoutHostMappingInfoVALVE
	.type vkGetDescriptorSetLayoutHostMappingInfoVALVE, %function
vkGetDescriptorSetLayoutHostMappingInfoVALVE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #452
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDescriptorSetLayoutSizeEXT
	.type vkGetDescriptorSetLayoutSizeEXT, %function
vkGetDescriptorSetLayoutSizeEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #453
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #454
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #455
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceAccelerationStructureCompatibilityKHR
	.type vkGetDeviceAccelerationStructureCompatibilityKHR, %function
vkGetDeviceAccelerationStructureCompatibilityKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #456
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #457
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #458
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceFaultInfoEXT
	.type vkGetDeviceFaultInfoEXT, %function
vkGetDeviceFaultInfoEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #459
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #460
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceGroupPeerMemoryFeaturesKHR
	.type vkGetDeviceGroupPeerMemoryFeaturesKHR, %function
vkGetDeviceGroupPeerMemoryFeaturesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #461
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #462
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #463
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #464
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #465
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #466
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #467
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #468
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #469
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #470
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #471
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #472
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceMicromapCompatibilityEXT
	.type vkGetDeviceMicromapCompatibilityEXT, %function
vkGetDeviceMicromapCompatibilityEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #473
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #474
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #475
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #476
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDeviceSubpassShadingMaxWorkgroupSizeHUAWEI
	.type vkGetDeviceSubpassShadingMaxWorkgroupSizeHUAWEI, %function
vkGetDeviceSubpassShadingMaxWorkgroupSizeHUAWEI:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #477
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDisplayModeProperties2KHR
	.type vkGetDisplayModeProperties2KHR, %function
vkGetDisplayModeProperties2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #478
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDisplayModePropertiesKHR
	.type vkGetDisplayModePropertiesKHR, %function
vkGetDisplayModePropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #479
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDisplayPlaneCapabilities2KHR
	.type vkGetDisplayPlaneCapabilities2KHR, %function
vkGetDisplayPlaneCapabilities2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #480
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDisplayPlaneCapabilitiesKHR
	.type vkGetDisplayPlaneCapabilitiesKHR, %function
vkGetDisplayPlaneCapabilitiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #481
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDisplayPlaneSupportedDisplaysKHR
	.type vkGetDisplayPlaneSupportedDisplaysKHR, %function
vkGetDisplayPlaneSupportedDisplaysKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #482
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDrmDisplayEXT
	.type vkGetDrmDisplayEXT, %function
vkGetDrmDisplayEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #483
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetDynamicRenderingTilePropertiesQCOM
	.type vkGetDynamicRenderingTilePropertiesQCOM, %function
vkGetDynamicRenderingTilePropertiesQCOM:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #484
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetEncodedVideoSessionParametersKHR
	.type vkGetEncodedVideoSessionParametersKHR, %function
vkGetEncodedVideoSessionParametersKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #485
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #486
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #487
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #488
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetFramebufferTilePropertiesQCOM
	.type vkGetFramebufferTilePropertiesQCOM, %function
vkGetFramebufferTilePropertiesQCOM:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #489
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetGeneratedCommandsMemoryRequirementsNV
	.type vkGetGeneratedCommandsMemoryRequirementsNV, %function
vkGetGeneratedCommandsMemoryRequirementsNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #490
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #491
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #492
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #493
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #494
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageOpaqueCaptureDescriptorDataEXT
	.type vkGetImageOpaqueCaptureDescriptorDataEXT, %function
vkGetImageOpaqueCaptureDescriptorDataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #495
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #496
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #497
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #498
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #499
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #500
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #501
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #502
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageViewAddressNVX
	.type vkGetImageViewAddressNVX, %function
vkGetImageViewAddressNVX:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #503
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageViewHandleNVX
	.type vkGetImageViewHandleNVX, %function
vkGetImageViewHandleNVX:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #504
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetImageViewOpaqueCaptureDescriptorDataEXT
	.type vkGetImageViewOpaqueCaptureDescriptorDataEXT, %function
vkGetImageViewOpaqueCaptureDescriptorDataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #505
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #506
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetLatencyTimingsNV
	.type vkGetLatencyTimingsNV, %function
vkGetLatencyTimingsNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #507
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #508
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #509
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #510
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #511
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #512
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #513
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #514
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetMemoryRemoteAddressNV
	.type vkGetMemoryRemoteAddressNV, %function
vkGetMemoryRemoteAddressNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #515
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetMicromapBuildSizesEXT
	.type vkGetMicromapBuildSizesEXT, %function
vkGetMicromapBuildSizesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #516
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPastPresentationTimingGOOGLE
	.type vkGetPastPresentationTimingGOOGLE, %function
vkGetPastPresentationTimingGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #517
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPerformanceParameterINTEL
	.type vkGetPerformanceParameterINTEL, %function
vkGetPerformanceParameterINTEL:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #518
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceCalibrateableTimeDomainsEXT
	.type vkGetPhysicalDeviceCalibrateableTimeDomainsEXT, %function
vkGetPhysicalDeviceCalibrateableTimeDomainsEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #519
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceCalibrateableTimeDomainsKHR
	.type vkGetPhysicalDeviceCalibrateableTimeDomainsKHR, %function
vkGetPhysicalDeviceCalibrateableTimeDomainsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #520
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceCooperativeMatrixPropertiesKHR
	.type vkGetPhysicalDeviceCooperativeMatrixPropertiesKHR, %function
vkGetPhysicalDeviceCooperativeMatrixPropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #521
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceCooperativeMatrixPropertiesNV
	.type vkGetPhysicalDeviceCooperativeMatrixPropertiesNV, %function
vkGetPhysicalDeviceCooperativeMatrixPropertiesNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #522
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceDisplayPlaneProperties2KHR
	.type vkGetPhysicalDeviceDisplayPlaneProperties2KHR, %function
vkGetPhysicalDeviceDisplayPlaneProperties2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #523
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceDisplayPlanePropertiesKHR
	.type vkGetPhysicalDeviceDisplayPlanePropertiesKHR, %function
vkGetPhysicalDeviceDisplayPlanePropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #524
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceDisplayProperties2KHR
	.type vkGetPhysicalDeviceDisplayProperties2KHR, %function
vkGetPhysicalDeviceDisplayProperties2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #525
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceDisplayPropertiesKHR
	.type vkGetPhysicalDeviceDisplayPropertiesKHR, %function
vkGetPhysicalDeviceDisplayPropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #526
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #527
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #528
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #529
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #530
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceExternalImageFormatPropertiesNV
	.type vkGetPhysicalDeviceExternalImageFormatPropertiesNV, %function
vkGetPhysicalDeviceExternalImageFormatPropertiesNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #531
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #532
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #533
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #534
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #535
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #536
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #537
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #538
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #539
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #540
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #541
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #542
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #543
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceFragmentShadingRatesKHR
	.type vkGetPhysicalDeviceFragmentShadingRatesKHR, %function
vkGetPhysicalDeviceFragmentShadingRatesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #544
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #545
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #546
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #547
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #548
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #549
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #550
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceMultisamplePropertiesEXT
	.type vkGetPhysicalDeviceMultisamplePropertiesEXT, %function
vkGetPhysicalDeviceMultisamplePropertiesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #551
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceOpticalFlowImageFormatsNV
	.type vkGetPhysicalDeviceOpticalFlowImageFormatsNV, %function
vkGetPhysicalDeviceOpticalFlowImageFormatsNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #552
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #553
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #554
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #555
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #556
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceQueueFamilyPerformanceQueryPassesKHR
	.type vkGetPhysicalDeviceQueueFamilyPerformanceQueryPassesKHR, %function
vkGetPhysicalDeviceQueueFamilyPerformanceQueryPassesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #557
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #558
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #559
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #560
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #561
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #562
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #563
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSupportedFramebufferMixedSamplesCombinationsNV
	.type vkGetPhysicalDeviceSupportedFramebufferMixedSamplesCombinationsNV, %function
vkGetPhysicalDeviceSupportedFramebufferMixedSamplesCombinationsNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #564
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSurfaceCapabilities2EXT
	.type vkGetPhysicalDeviceSurfaceCapabilities2EXT, %function
vkGetPhysicalDeviceSurfaceCapabilities2EXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #565
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSurfaceCapabilities2KHR
	.type vkGetPhysicalDeviceSurfaceCapabilities2KHR, %function
vkGetPhysicalDeviceSurfaceCapabilities2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #566
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #567
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceSurfaceFormats2KHR
	.type vkGetPhysicalDeviceSurfaceFormats2KHR, %function
vkGetPhysicalDeviceSurfaceFormats2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #568
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #569
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #570
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #571
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #572
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #573
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceVideoCapabilitiesKHR
	.type vkGetPhysicalDeviceVideoCapabilitiesKHR, %function
vkGetPhysicalDeviceVideoCapabilitiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #574
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR
	.type vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR, %function
vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #575
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPhysicalDeviceVideoFormatPropertiesKHR
	.type vkGetPhysicalDeviceVideoFormatPropertiesKHR, %function
vkGetPhysicalDeviceVideoFormatPropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #576
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #577
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #578
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #579
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #580
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPipelineIndirectDeviceAddressNV
	.type vkGetPipelineIndirectDeviceAddressNV, %function
vkGetPipelineIndirectDeviceAddressNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #581
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPipelineIndirectMemoryRequirementsNV
	.type vkGetPipelineIndirectMemoryRequirementsNV, %function
vkGetPipelineIndirectMemoryRequirementsNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #582
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetPipelinePropertiesEXT
	.type vkGetPipelinePropertiesEXT, %function
vkGetPipelinePropertiesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #583
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #584
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #585
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #586
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #587
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #588
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #589
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetRayTracingShaderGroupHandlesKHR
	.type vkGetRayTracingShaderGroupHandlesKHR, %function
vkGetRayTracingShaderGroupHandlesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #590
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetRayTracingShaderGroupHandlesNV
	.type vkGetRayTracingShaderGroupHandlesNV, %function
vkGetRayTracingShaderGroupHandlesNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #591
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #592
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetRefreshCycleDurationGOOGLE
	.type vkGetRefreshCycleDurationGOOGLE, %function
vkGetRefreshCycleDurationGOOGLE:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #593
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #594
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #595
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #596
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSamplerOpaqueCaptureDescriptorDataEXT
	.type vkGetSamplerOpaqueCaptureDescriptorDataEXT, %function
vkGetSamplerOpaqueCaptureDescriptorDataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #597
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #598
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSemaphoreCounterValueKHR
	.type vkGetSemaphoreCounterValueKHR, %function
vkGetSemaphoreCounterValueKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #599
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #600
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #601
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetShaderBinaryDataEXT
	.type vkGetShaderBinaryDataEXT, %function
vkGetShaderBinaryDataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #602
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetShaderInfoAMD
	.type vkGetShaderInfoAMD, %function
vkGetShaderInfoAMD:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #603
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetShaderModuleCreateInfoIdentifierEXT
	.type vkGetShaderModuleCreateInfoIdentifierEXT, %function
vkGetShaderModuleCreateInfoIdentifierEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #604
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetShaderModuleIdentifierEXT
	.type vkGetShaderModuleIdentifierEXT, %function
vkGetShaderModuleIdentifierEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #605
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSwapchainCounterEXT
	.type vkGetSwapchainCounterEXT, %function
vkGetSwapchainCounterEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #606
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #607
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #608
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #609
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetSwapchainStatusKHR
	.type vkGetSwapchainStatusKHR, %function
vkGetSwapchainStatusKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #610
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetValidationCacheDataEXT
	.type vkGetValidationCacheDataEXT, %function
vkGetValidationCacheDataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #611
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkGetVideoSessionMemoryRequirementsKHR
	.type vkGetVideoSessionMemoryRequirementsKHR, %function
vkGetVideoSessionMemoryRequirementsKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #612
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #613
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #614
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #615
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #616
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #617
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #618
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkInitializePerformanceApiINTEL
	.type vkInitializePerformanceApiINTEL, %function
vkInitializePerformanceApiINTEL:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #619
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #620
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkLatencySleepNV
	.type vkLatencySleepNV, %function
vkLatencySleepNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #621
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #622
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #623
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkMapMemory2KHR
	.type vkMapMemory2KHR, %function
vkMapMemory2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #624
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #625
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #626
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkMergeValidationCachesEXT
	.type vkMergeValidationCachesEXT, %function
vkMergeValidationCachesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #627
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #628
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #629
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #630
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #631
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #632
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #633
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #634
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #635
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #636
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #637
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueNotifyOutOfBandNV
	.type vkQueueNotifyOutOfBandNV, %function
vkQueueNotifyOutOfBandNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #638
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #639
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkQueueSetPerformanceConfigurationINTEL
	.type vkQueueSetPerformanceConfigurationINTEL, %function
vkQueueSetPerformanceConfigurationINTEL:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #640
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #641
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #642
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #643
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #644
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #645
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #646
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #647
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #648
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #649
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #650
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #651
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkRegisterDeviceEventEXT
	.type vkRegisterDeviceEventEXT, %function
vkRegisterDeviceEventEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #652
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkRegisterDisplayEventEXT
	.type vkRegisterDisplayEventEXT, %function
vkRegisterDisplayEventEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #653
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkReleaseDisplayEXT
	.type vkReleaseDisplayEXT, %function
vkReleaseDisplayEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #654
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkReleasePerformanceConfigurationINTEL
	.type vkReleasePerformanceConfigurationINTEL, %function
vkReleasePerformanceConfigurationINTEL:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #655
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkReleaseProfilingLockKHR
	.type vkReleaseProfilingLockKHR, %function
vkReleaseProfilingLockKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #656
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #657
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #658
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #659
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #660
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #661
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #662
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #663
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #664
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #665
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkResetQueryPoolEXT
	.type vkResetQueryPoolEXT, %function
vkResetQueryPoolEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #666
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #667
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #668
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #669
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetDeviceMemoryPriorityEXT
	.type vkSetDeviceMemoryPriorityEXT, %function
vkSetDeviceMemoryPriorityEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #670
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #671
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetHdrMetadataEXT
	.type vkSetHdrMetadataEXT, %function
vkSetHdrMetadataEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #672
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetLatencyMarkerNV
	.type vkSetLatencyMarkerNV, %function
vkSetLatencyMarkerNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #673
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetLatencySleepModeNV
	.type vkSetLatencySleepModeNV, %function
vkSetLatencySleepModeNV:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #674
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSetLocalDimmingAMD
	.type vkSetLocalDimmingAMD, %function
vkSetLocalDimmingAMD:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #675
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #676
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #677
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #678
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkSignalSemaphoreKHR
	.type vkSignalSemaphoreKHR, %function
vkSignalSemaphoreKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #679
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #680
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #681
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #682
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #683
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #684
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #685
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #686
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUninitializePerformanceApiINTEL
	.type vkUninitializePerformanceApiINTEL, %function
vkUninitializePerformanceApiINTEL:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #687
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #688
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #689
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUnmapMemory2KHR
	.type vkUnmapMemory2KHR, %function
vkUnmapMemory2KHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #690
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #691
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #692
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #693
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #694
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #695
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #696
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkUpdateVideoSessionParametersKHR
	.type vkUpdateVideoSessionParametersKHR, %function
vkUpdateVideoSessionParametersKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #697
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #698
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkWaitForPresentKHR
	.type vkWaitForPresentKHR, %function
vkWaitForPresentKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #699
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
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
	stp x10, x11, [sp, #-16]!
	mov w0, #700
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkWaitSemaphoresKHR
	.type vkWaitSemaphoresKHR, %function
vkWaitSemaphoresKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #701
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkWriteAccelerationStructuresPropertiesKHR
	.type vkWriteAccelerationStructuresPropertiesKHR, %function
vkWriteAccelerationStructuresPropertiesKHR:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #702
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
	.globl vkWriteMicromapsPropertiesEXT
	.type vkWriteMicromapsPropertiesEXT, %function
vkWriteMicromapsPropertiesEXT:
	stp x0, x1, [sp, #-16]!
	stp x2, x3, [sp, #-16]!
	stp x4, x5, [sp, #-16]!
	stp x6, x7, [sp, #-16]!
	stp x8, x9, [sp, #-16]!
	stp x10, x11, [sp, #-16]!
	mov w0, #703
	bl nbv_resolve
	mov x16, x0
	ldp x10, x11, [sp], #16
	ldp x8, x9, [sp], #16
	ldp x6, x7, [sp], #16
	ldp x4, x5, [sp], #16
	ldp x2, x3, [sp], #16
	ldp x0, x1, [sp], #16
	br x16
