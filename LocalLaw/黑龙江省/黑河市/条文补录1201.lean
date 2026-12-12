import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第二十一条（节选）　市人民政府法制工作机构应当及时掌握市政府各部门落实立法计划的情况，
及时办理
-/
def check_d1e809aaf680_21 : Rule := ⟨.time, "市人民政府法制工作机构", "及时", "掌握市政府各部门落实立法计划的情况"⟩
theorem rule_d1e809aaf680_21 (e : Evidence) :
    review check_d1e809aaf680_21 e = .complete ↔ fulfilled check_d1e809aaf680_21 e :=
  complete_iff check_d1e809aaf680_21 e
example : tests check_d1e809aaf680_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_b1cd00625b3f_10 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_b1cd00625b3f_10 (e : Evidence) :
    review check_b1cd00625b3f_10 e = .complete ↔ fulfilled check_b1cd00625b3f_10 e :=
  complete_iff check_b1cd00625b3f_10 e
example : tests check_b1cd00625b3f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第四十一条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_b1cd00625b3f_41 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_b1cd00625b3f_41 (e : Evidence) :
    review check_b1cd00625b3f_41 e = .complete ↔ fulfilled check_b1cd00625b3f_41 e :=
  complete_iff check_b1cd00625b3f_41 e
example : tests check_b1cd00625b3f_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第三十八条（节选）　环境卫生设施应当及时养护、维修和更新，
及时办理
-/
def check_0667f4dd3dec_38 : Rule := ⟨.time, "环境卫生设施", "及时", "养护、维修和更新"⟩
theorem rule_0667f4dd3dec_38 (e : Evidence) :
    review check_0667f4dd3dec_38 e = .complete ↔ fulfilled check_0667f4dd3dec_38 e :=
  complete_iff check_0667f4dd3dec_38 e
example : tests check_0667f4dd3dec_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第五十六条（节选）　工业企业和医疗、科研等单位产生的工业固体废物、医疗废物或者危险废物，应当按照环境保护法律、法规的有关规定管理和处置，
依指定依据办理
-/
def check_0667f4dd3dec_56 : Rule := ⟨.basis, "工业企业和医疗、科研等单位产生的工业固体废物、医疗废物或者危险废物，", "按照环境保护法律、法规的有关规定", "管理和处置"⟩
theorem rule_0667f4dd3dec_56 (e : Evidence) :
    review check_0667f4dd3dec_56 e = .complete ↔ fulfilled check_0667f4dd3dec_56 e :=
  complete_iff check_0667f4dd3dec_56 e
example : tests check_0667f4dd3dec_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第三十四条（节选）　有关部门应当向社会公布举报方式和途径，
社会公开
-/
def check_b6d9d8eb846f_34 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布举报方式和途径"⟩
theorem rule_b6d9d8eb846f_34 (e : Evidence) :
    review check_b6d9d8eb846f_34 e = .complete ↔ fulfilled check_b6d9d8eb846f_34 e :=
  complete_iff check_b6d9d8eb846f_34 e
example : tests check_b6d9d8eb846f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第十五条（节选）　县（市、区）网格化管理服务机构应当会同有关部门编制网格管理服务事项清单，
会同办理
-/
def check_0b076f2f1946_15 : Rule := ⟨.joint, "县（市、区）网格化管理服务机构", "会同有关部门", "编制网格管理服务事项清单"⟩
theorem rule_0b076f2f1946_15 (e : Evidence) :
    review check_0b076f2f1946_15 e = .complete ↔ fulfilled check_0b076f2f1946_15 e :=
  complete_iff check_0b076f2f1946_15 e
example : tests check_0b076f2f1946_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第八条（节选）　有关部门应当及时受理举报并依法处理。
及时办理
-/
def check_a86f8e2c5bfa_8 : Rule := ⟨.time, "有关部门", "及时", "受理举报并依法处理"⟩
theorem rule_a86f8e2c5bfa_8 (e : Evidence) :
    review check_a86f8e2c5bfa_8 e = .complete ↔ fulfilled check_a86f8e2c5bfa_8 e :=
  complete_iff check_a86f8e2c5bfa_8 e
example : tests check_a86f8e2c5bfa_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第二十二条（节选）　有关单位发生突发性事故，造成或者可能造成饮用水水源发生水污染事故的，应当立即启动本单位的应急方案，
立即办理
-/
def check_a86f8e2c5bfa_22 : Rule := ⟨.time, "有关单位发生突发性事故，造成或者可能造成饮用水水源发生水污染事故的，", "立即", "启动本单位的应急方案"⟩
theorem rule_a86f8e2c5bfa_22 (e : Evidence) :
    review check_a86f8e2c5bfa_22 e = .complete ↔ fulfilled check_a86f8e2c5bfa_22 e :=
  complete_iff check_a86f8e2c5bfa_22 e
example : tests check_a86f8e2c5bfa_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
