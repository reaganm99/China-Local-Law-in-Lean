import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第七条（节选）　审计机关对县（区）物业管理主管部门代管的物业质量保修金、住宅专项维修资金、首次业主大会筹备经费的归集、管理和拨付，应当定期进行审计监督。
周期办理
-/
def check_2b54dc849111_7 : Rule := ⟨.period, "审计机关对县（区）物业管理主管部门代管的物业质量保修金、住宅专项维修资金、首次业主大会筹备经费的归集、管理和拨付，", "定期", "进行审计监督"⟩
theorem rule_2b54dc849111_7 (e : Evidence) :
    review check_2b54dc849111_7 e = .complete ↔ fulfilled check_2b54dc849111_7 e :=
  complete_iff check_2b54dc849111_7 e
example : tests check_2b54dc849111_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第四条（节选）　市、县（区）人民政府财政、科学技术主管部门应当会同有关部门加强财政性科学技术资金的绩效管理，
会同办理
-/
def check_7ff552eea3f1_4 : Rule := ⟨.joint, "市、县（区）人民政府财政、科学技术主管部门", "会同有关部门", "加强财政性科学技术资金的绩效管理"⟩
theorem rule_7ff552eea3f1_4 (e : Evidence) :
    review check_7ff552eea3f1_4 e = .complete ↔ fulfilled check_7ff552eea3f1_4 e :=
  complete_iff check_7ff552eea3f1_4 e
example : tests check_7ff552eea3f1_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第十三条（节选）　禁入期限届满，应当及时撤除犬只禁入标识。
及时办理
-/
def check_ed088fda0b03_13 : Rule := ⟨.time, "禁入期限届满，", "及时", "撤除犬只禁入标识"⟩
theorem rule_ed088fda0b03_13 (e : Evidence) :
    review check_ed088fda0b03_13 e = .complete ↔ fulfilled check_ed088fda0b03_13 e :=
  complete_iff check_ed088fda0b03_13 e
example : tests check_ed088fda0b03_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第二十六条（节选）　市、县（区）精神文明建设工作机构应当定期检查、考核相关责任部门的文明行为促进工作。
周期办理
-/
def check_fa826f46ec5b_26 : Rule := ⟨.period, "市、县（区）精神文明建设工作机构", "定期", "检查、考核相关责任部门的文明行为促进工作"⟩
theorem rule_fa826f46ec5b_26 (e : Evidence) :
    review check_fa826f46ec5b_26 e = .complete ↔ fulfilled check_fa826f46ec5b_26 e :=
  complete_iff check_fa826f46ec5b_26 e
example : tests check_fa826f46ec5b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第七条（节选）　相应的法律、行政法规或者省地方性法规制定、修改、废止后，本市地方性法规与其相抵触的，应当及时进行修改或者废止。
及时办理
-/
def check_69034bfeb53f_7 : Rule := ⟨.time, "相应的法律、行政法规或者省地方性法规制定、修改、废止后，本市地方性法规与其相抵触的，", "及时", "进行修改或者废止"⟩
theorem rule_69034bfeb53f_7 (e : Evidence) :
    review check_69034bfeb53f_7 e = .complete ↔ fulfilled check_69034bfeb53f_7 e :=
  complete_iff check_69034bfeb53f_7 e
example : tests check_69034bfeb53f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
