import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第十六条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_a5cd4a92aa86_16 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_a5cd4a92aa86_16 (e : Evidence) :
    review check_a5cd4a92aa86_16 e = .complete ↔ fulfilled check_a5cd4a92aa86_16 e :=
  complete_iff check_a5cd4a92aa86_16 e
example : tests check_a5cd4a92aa86_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第二十三条（节选）　被任命人员就职时应当依照法律规定公开进行宪法宣誓。
依指定依据办理
-/
def check_a5cd4a92aa86_23 : Rule := ⟨.basis, "被任命人员就职时", "依照法律规定", "公开进行宪法宣誓"⟩
theorem rule_a5cd4a92aa86_23 (e : Evidence) :
    review check_a5cd4a92aa86_23 e = .complete ↔ fulfilled check_a5cd4a92aa86_23 e :=
  complete_iff check_a5cd4a92aa86_23 e
example : tests check_a5cd4a92aa86_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第二十六条（节选）　常务委员会执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_a5cd4a92aa86_26 : Rule := ⟨.time, "常务委员会执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_a5cd4a92aa86_26 (e : Evidence) :
    review check_a5cd4a92aa86_26 e = .complete ↔ fulfilled check_a5cd4a92aa86_26 e :=
  complete_iff check_a5cd4a92aa86_26 e
example : tests check_a5cd4a92aa86_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第五十八条（节选）　市人民代表大会常务委员会公告及其颁布的地方性法规，应当及时在《那曲市人民代表大会常务委员会公报》、《那曲报》上以国家通用语言文字和藏语言文字全文刊载。
及时办理
-/
def check_ad4a4313dbf9_58 : Rule := ⟨.time, "市人民代表大会常务委员会公告及其颁布的地方性法规，", "及时", "在《那曲市人民代表大会常务委员会公报》、《那曲报》上以国家通用语言文字和藏语言文字全文刊载"⟩
theorem rule_ad4a4313dbf9_58 (e : Evidence) :
    review check_ad4a4313dbf9_58 e = .complete ↔ fulfilled check_ad4a4313dbf9_58 e :=
  complete_iff check_ad4a4313dbf9_58 e
example : tests check_ad4a4313dbf9_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第二十八条（节选）　照明亮化设施损坏的，应当及时维修或者更换，
及时办理
-/
def check_758078a36296_28 : Rule := ⟨.time, "照明亮化设施损坏的，", "及时", "维修或者更换"⟩
theorem rule_758078a36296_28 (e : Evidence) :
    review check_758078a36296_28 e = .complete ↔ fulfilled check_758078a36296_28 e :=
  complete_iff check_758078a36296_28 e
example : tests check_758078a36296_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十六条（节选）　有关部门应当向社会公布举报方式和途径，
社会公开
-/
def check_ab5c970de08e_26 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布举报方式和途径"⟩
theorem rule_ab5c970de08e_26 (e : Evidence) :
    review check_ab5c970de08e_26 e = .complete ↔ fulfilled check_ab5c970de08e_26 e :=
  complete_iff check_ab5c970de08e_26 e
example : tests check_ab5c970de08e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门应当每年组织那曲冬虫夏草保护发展规划实施情况的检查、监督和评估，
逐年办理
-/
def check_5972f075a288_30 : Rule := ⟨.period, "市、县（区）人民政府及其有关部门", "每年", "组织那曲冬虫夏草保护发展规划实施情况的检查、监督和评估"⟩
theorem rule_5972f075a288_30 (e : Evidence) :
    review check_5972f075a288_30 e = .complete ↔ fulfilled check_5972f075a288_30 e :=
  complete_iff check_5972f075a288_30 e
example : tests check_5972f075a288_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第三十条（节选）　市、县（区）人民政府应当定期组织有关部门开展饮用水水源地环境风险隐患排查，
周期办理
-/
def check_fad54f77c27e_30 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "组织有关部门开展饮用水水源地环境风险隐患排查"⟩
theorem rule_fad54f77c27e_30 (e : Evidence) :
    review check_fad54f77c27e_30 e = .complete ↔ fulfilled check_fad54f77c27e_30 e :=
  complete_iff check_fad54f77c27e_30 e
example : tests check_fad54f77c27e_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
