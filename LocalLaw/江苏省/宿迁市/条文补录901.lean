import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第十五条（节选）　企业可以对本单位的产业工人职业技能等级进行评价激励。
主体许可行为
-/
def check_9dd47e6b6c41_15 : Rule := ⟨.may, none, some "企业", "对本单位的产业工人职业技能等级进行评价激励"⟩
theorem rule_9dd47e6b6c41_15 (x : Request) :
    basis check_9dd47e6b6c41_15 x = .allowed ↔ established check_9dd47e6b6c41_15 x :=
  basis_iff check_9dd47e6b6c41_15 x
example : tests check_9dd47e6b6c41_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第八条（节选）　物业管理区域内业主户数超过三百户的，可以成立业主代表大会履行业主大会职责。
条件许可行为
-/
def check_9df7081475d8_8 : Rule := ⟨.may, some "物业管理区域内业主户数超过三百户的", none, "成立业主代表大会履行业主大会职责"⟩
theorem rule_9df7081475d8_8 (x : Request) :
    basis check_9df7081475d8_8 x = .allowed ↔ established check_9df7081475d8_8 x :=
  basis_iff check_9df7081475d8_8 x
example : tests check_9df7081475d8_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第五十三条（节选）　市物业管理协会可以制定物业服务合同示范文本。
主体许可行为
-/
def check_9df7081475d8_53 : Rule := ⟨.may, none, some "市物业管理协会", "制定物业服务合同示范文本"⟩
theorem rule_9df7081475d8_53 (x : Request) :
    basis check_9df7081475d8_53 x = .allowed ↔ established check_9df7081475d8_53 x :=
  basis_iff check_9df7081475d8_53 x
example : tests check_9df7081475d8_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第十三条（节选）　县（区）、乡镇人民政府可以根据当地经济发展水平建设较高技术等级农村公路。
主体许可行为
-/
def check_0bdce701464a_13 : Rule := ⟨.may, none, some "县（区）、乡镇人民政府", "根据当地经济发展水平建设较高技术等级农村公路"⟩
theorem rule_0bdce701464a_13 (x : Request) :
    basis check_0bdce701464a_13 x = .allowed ↔ established check_0bdce701464a_13 x :=
  basis_iff check_0bdce701464a_13 x
example : tests check_0bdce701464a_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第二十七条（节选）　农贸市场开办者和场内经营者可以依法成立或者加入行业协会。
主体许可行为
-/
def check_713f456be461_27 : Rule := ⟨.may, none, some "农贸市场开办者和场内经营者", "依法成立或者加入行业协会"⟩
theorem rule_713f456be461_27 (x : Request) :
    basis check_713f456be461_27 x = .allowed ↔ established check_713f456be461_27 x :=
  basis_iff check_713f456be461_27 x
example : tests check_713f456be461_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第三十五条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_293e5007a7be_35 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_293e5007a7be_35 (x : Request) :
    basis check_293e5007a7be_35 x = .allowed ↔ established check_293e5007a7be_35 x :=
  basis_iff check_293e5007a7be_35 x
example : tests check_293e5007a7be_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第七十五条（节选）　专门委员会、常务委员会工作机构可以组织或者委托第三方对地方性法规或者其中有关规定进行立法后评估。
主体许可行为
-/
def check_293e5007a7be_75 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "组织或者委托第三方对地方性法规或者其中有关规定进行立法后评估"⟩
theorem rule_293e5007a7be_75 (x : Request) :
    basis check_293e5007a7be_75 x = .allowed ↔ established check_293e5007a7be_75 x :=
  basis_iff check_293e5007a7be_75 x
example : tests check_293e5007a7be_75 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第五十三条（节选）　社会应急救援队伍配合政府开展应急救援、应急演练等相关应急救援工作的，可以给予适当经费补助。
条件许可行为
-/
def check_e7605cb52c4c_53 : Rule := ⟨.may, some "社会应急救援队伍配合政府开展应急救援、应急演练等相关应急救援工作的", none, "给予适当经费补助"⟩
theorem rule_e7605cb52c4c_53 (x : Request) :
    basis check_e7605cb52c4c_53 x = .allowed ↔ established check_e7605cb52c4c_53 x :=
  basis_iff check_e7605cb52c4c_53 x
example : tests check_e7605cb52c4c_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第十七条（节选）　市、县（区）人民政府可以按照国家和省有关规定申请将湿地纳入国家公园、自然保护区或者自然公园。
主体许可行为
-/
def check_9c2b30aeec61_17 : Rule := ⟨.may, none, some "市、县（区）人民政府", "按照国家和省有关规定申请将湿地纳入国家公园、自然保护区或者自然公园"⟩
theorem rule_9c2b30aeec61_17 (x : Request) :
    basis check_9c2b30aeec61_17 x = .allowed ↔ established check_9c2b30aeec61_17 x :=
  basis_iff check_9c2b30aeec61_17 x
example : tests check_9c2b30aeec61_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第四条（节选）　市人民政府可以根据经济社会发展水平、生活垃圾特性和处置利用需要对生活垃圾的具体分类进行调整并及时向社会公布。
主体许可行为
-/
def check_3d363891cc18_4 : Rule := ⟨.may, none, some "市人民政府", "根据经济社会发展水平、生活垃圾特性和处置利用需要对生活垃圾的具体分类进行调整并及时向社会公布"⟩
theorem rule_3d363891cc18_4 (x : Request) :
    basis check_3d363891cc18_4 x = .allowed ↔ established check_3d363891cc18_4 x :=
  basis_iff check_3d363891cc18_4 x
example : tests check_3d363891cc18_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第三十八条（节选）　任何单位和个人有权对违反生活垃圾分类管理的行为进行劝阻、制止、投诉和举报。
主体权利行使
-/
def check_3d363891cc18_38 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理的行为进行劝阻、制止、投诉和举报"⟩
theorem rule_3d363891cc18_38 (x : Request) :
    basis check_3d363891cc18_38 x = .entitled ↔ established check_3d363891cc18_38 x :=
  basis_iff check_3d363891cc18_38 x
example : tests check_3d363891cc18_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第二十八条（节选）　社会信用综合管理部门可以按照国家有关规定对市场主体的信用状况进行公共信用综合评价。
主体许可行为
-/
def check_5079ded6f420_28 : Rule := ⟨.may, none, some "社会信用综合管理部门", "按照国家有关规定对市场主体的信用状况进行公共信用综合评价"⟩
theorem rule_5079ded6f420_28 (x : Request) :
    basis check_5079ded6f420_28 x = .allowed ↔ established check_5079ded6f420_28 x :=
  basis_iff check_5079ded6f420_28 x
example : tests check_5079ded6f420_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
