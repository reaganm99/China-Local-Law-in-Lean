import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十二条（节选）　学生父母或者其他监护人应当合理安排学生作息，保障学生休息、娱乐、体育锻炼时间，避免加重学习负担，促进学生身心健康和全面发展。学生父母或者其他监护人应当关注学生使用手机等智能终端产品情况，防范学生接触可能影响其身心健康的网络信息，合理安排学生使用网络的时间，配合学校做好手机等智能终端产品的使用管理。
两项义务分句核对
-/
def check_fc0418839e1d_32 : Rule :=
  ⟨⟨"学生父母或者其他监护人", .must, "合理安排学生作息，保障学生休息、娱乐、体育锻炼时间，避免加重学习负担，促进学生身心健康和全面发展"⟩, ⟨"学生父母或者其他监护人", .must, "关注学生使用手机等智能终端产品情况，防范学生接触可能影响其身心健康的网络信息，合理安排学生使用网络的时间，配合学校做好手机等智能终端产品的使用管理"⟩⟩
theorem rule_fc0418839e1d_32 (e : Evidence) :
    review check_fc0418839e1d_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fc0418839e1d_32.first = .yes ∧ e.happened true check_fc0418839e1d_32.first = desired .must) ∧
      (e.applies false check_fc0418839e1d_32.second = .yes ∧ e.happened false check_fc0418839e1d_32.second = desired .must) :=
  both_iff check_fc0418839e1d_32 e
example : tests check_fc0418839e1d_32 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第十条（节选）　法律、法规实施机关和有关单位应当支持和配合执法检查组的工作，向执法检查组提供真实情况和有关资料，不得阻挠任何单位和个人向执法检查组反映情况。
先义务后禁止分句核对
-/
def check_b3983d5759e7_10 : Rule :=
  ⟨⟨"法律、法规实施机关和有关单位", .must, "支持和配合执法检查组的工作，向执法检查组提供真实情况和有关资料"⟩, ⟨"法律、法规实施机关和有关单位", .mustNot, "阻挠任何单位和个人向执法检查组反映情况"⟩⟩
theorem rule_b3983d5759e7_10 (e : Evidence) :
    review check_b3983d5759e7_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b3983d5759e7_10.first = .yes ∧ e.happened true check_b3983d5759e7_10.first = desired .must) ∧
      (e.applies false check_b3983d5759e7_10.second = .yes ∧ e.happened false check_b3983d5759e7_10.second = desired .mustNot) :=
  both_iff check_b3983d5759e7_10 e
example : tests check_b3983d5759e7_10 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第二十四条（节选）　互联网租赁车辆运营企业应当履行企业主体责任，遵守市、县级市（区）人民政府及其有关部门允许的投放范围、数量和相关管理要求，有序投放车辆，对车辆规范停放实施跟踪管理，加强车辆日常养护，保持车身清洁，及时回收故障、破损、废弃车辆。承租人应当文明使用互联网租赁车辆，使用后有序停放。
两项义务分句核对
-/
def check_de15729894bf_24 : Rule :=
  ⟨⟨"互联网租赁车辆运营企业", .must, "履行企业主体责任，遵守市、县级市（区）人民政府及其有关部门允许的投放范围、数量和相关管理要求，有序投放车辆，对车辆规范停放实施跟踪管理，加强车辆日常养护，保持车身清洁，及时回收故障、破损、废弃车辆"⟩, ⟨"承租人", .must, "文明使用互联网租赁车辆，使用后有序停放"⟩⟩
theorem rule_de15729894bf_24 (e : Evidence) :
    review check_de15729894bf_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_de15729894bf_24.first = .yes ∧ e.happened true check_de15729894bf_24.first = desired .must) ∧
      (e.applies false check_de15729894bf_24.second = .yes ∧ e.happened false check_de15729894bf_24.second = desired .must) :=
  both_iff check_de15729894bf_24 e
example : tests check_de15729894bf_24 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二十二条（节选）　市、吴中区人民政府及其有关部门应当提高太湖生态岛内公路建设质量和养护水平，规划建设慢行交通系统，组织优化太湖生态岛内公共交通。市、吴中区人民政府及其有关部门应当加快公共停车场和新能源交通基础设施规划建设，逐步推行限制燃油机动车进岛、游客免费驳载等交通管理服务措施。
两项义务分句核对
-/
def check_a43f45a88a07_22 : Rule :=
  ⟨⟨"市、吴中区人民政府及其有关部门", .must, "提高太湖生态岛内公路建设质量和养护水平，规划建设慢行交通系统，组织优化太湖生态岛内公共交通"⟩, ⟨"市、吴中区人民政府及其有关部门", .must, "加快公共停车场和新能源交通基础设施规划建设，逐步推行限制燃油机动车进岛、游客免费驳载等交通管理服务措施"⟩⟩
theorem rule_a43f45a88a07_22 (e : Evidence) :
    review check_a43f45a88a07_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a43f45a88a07_22.first = .yes ∧ e.happened true check_a43f45a88a07_22.first = desired .must) ∧
      (e.applies false check_a43f45a88a07_22.second = .yes ∧ e.happened false check_a43f45a88a07_22.second = desired .must) :=
  both_iff check_a43f45a88a07_22 e
example : tests check_a43f45a88a07_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第二十八条（节选）　家庭应当创造良好的学习环境，营造乐学善学的家庭学习氛围，树立积极向上的生活态度，开展丰富多彩的学习活动。父母或者其他监护人应当为未成年人提供学习示范和引导，开展家庭学习、亲子学习等活动。
两项义务分句核对
-/
def check_20e22f94e454_28 : Rule :=
  ⟨⟨"家庭", .must, "创造良好的学习环境，营造乐学善学的家庭学习氛围，树立积极向上的生活态度，开展丰富多彩的学习活动"⟩, ⟨"父母或者其他监护人", .must, "为未成年人提供学习示范和引导，开展家庭学习、亲子学习等活动"⟩⟩
theorem rule_20e22f94e454_28 (e : Evidence) :
    review check_20e22f94e454_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_20e22f94e454_28.first = .yes ∧ e.happened true check_20e22f94e454_28.first = desired .must) ∧
      (e.applies false check_20e22f94e454_28.second = .yes ∧ e.happened false check_20e22f94e454_28.second = desired .must) :=
  both_iff check_20e22f94e454_28 e
example : tests check_20e22f94e454_28 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
