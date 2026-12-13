import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第九条（节选）　在专利申请公布或者公告前，与发明创造技术方案有关的人员对该技术方案负有保密义务。
特定人义务与承担记录
-/
def check_5798946539f6_9 : Rule :=
  ⟨"在专利申请公布或者公告前", "与发明创造技术方案有关的人员对该技术方案", "", "保密义务", .duty⟩
theorem rule_5798946539f6_9 (e : Evidence) :
    review check_5798946539f6_9 e = outcome check_5798946539f6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5798946539f6_9.context = .yes ∧ e.party check_5798946539f6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5798946539f6_9.action = .yes ∧ qualification check_5798946539f6_9 e = .yes :=
  review_iff check_5798946539f6_9 e
example : tests check_5798946539f6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二十二条（节选）　民族学校的校办企业享受给予民族企业的优惠待遇。
特定人享有权益或待遇的条件
-/
def check_ffe702c5e8ef_22 : Rule :=
  ⟨"本条适用范围与共同条件", "民族学校的校办企业", "", "给予民族企业的优惠待遇", .right⟩
theorem rule_ffe702c5e8ef_22 (e : Evidence) :
    review check_ffe702c5e8ef_22 e = outcome check_ffe702c5e8ef_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffe702c5e8ef_22.context = .yes ∧ e.party check_ffe702c5e8ef_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffe702c5e8ef_22.action = .yes ∧ qualification check_ffe702c5e8ef_22 e = .yes :=
  review_iff check_ffe702c5e8ef_22 e
example : tests check_ffe702c5e8ef_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第二十四条（节选）　本条例公布前已获准举办的台湾同胞投资企业，自本条例实施之日起，均可享受本条例的优惠待遇。
特定人享有权益或待遇的条件
-/
def check_8c060a090c18_24 : Rule :=
  ⟨"本条例公布前已获准举办的台湾同胞投资企业，自本条例实施之日起，均可", "本分句依上下文确定的适用主体", "", "本条例的优惠待遇", .right⟩
theorem rule_8c060a090c18_24 (e : Evidence) :
    review check_8c060a090c18_24 e = outcome check_8c060a090c18_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c060a090c18_24.context = .yes ∧ e.party check_8c060a090c18_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c060a090c18_24.action = .yes ∧ qualification check_8c060a090c18_24 e = .yes :=
  review_iff check_8c060a090c18_24 e
example : tests check_8c060a090c18_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第二十四条（节选）　从事残疾人教育工作的教师和手语翻译、盲文翻译享受特殊教育津贴；
特定人享有权益或待遇的条件
-/
def check_0c10d98d54c1_24 : Rule :=
  ⟨"从事残疾人教育工作的教师和手语翻译、盲文翻译", "本分句依上下文确定的适用主体", "", "特殊教育津贴", .right⟩
theorem rule_0c10d98d54c1_24 (e : Evidence) :
    review check_0c10d98d54c1_24 e = outcome check_0c10d98d54c1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c10d98d54c1_24.context = .yes ∧ e.party check_0c10d98d54c1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c10d98d54c1_24.action = .yes ∧ qualification check_0c10d98d54c1_24 e = .yes :=
  review_iff check_0c10d98d54c1_24 e
example : tests check_0c10d98d54c1_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第三十九条（节选）　各级人民政府对享受最低生活保障待遇后生活仍有困难的残疾人和残疾人家庭给予专项救助；
特定人享有权益或待遇的条件
-/
def check_0c10d98d54c1_39 : Rule :=
  ⟨"各级人民政府对", "本分句依上下文确定的适用主体", "", "最低生活保障待遇后生活仍有困难的残疾人和残疾人家庭给予专项救助", .right⟩
theorem rule_0c10d98d54c1_39 (e : Evidence) :
    review check_0c10d98d54c1_39 e = outcome check_0c10d98d54c1_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c10d98d54c1_39.context = .yes ∧ e.party check_0c10d98d54c1_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c10d98d54c1_39.action = .yes ∧ qualification check_0c10d98d54c1_39 e = .yes :=
  review_iff check_0c10d98d54c1_39 e
example : tests check_0c10d98d54c1_39 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第四十条（节选）　民办学校享受国家规定的税收优惠政策；
特定人享有权益或待遇的条件
-/
def check_22f965fc617c_40 : Rule :=
  ⟨"本条适用范围与共同条件", "民办学校", "", "国家规定的税收优惠政策", .right⟩
theorem rule_22f965fc617c_40 (e : Evidence) :
    review check_22f965fc617c_40 e = outcome check_22f965fc617c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_22f965fc617c_40.context = .yes ∧ e.party check_22f965fc617c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22f965fc617c_40.action = .yes ∧ qualification check_22f965fc617c_40 e = .yes :=
  review_iff check_22f965fc617c_40 e
example : tests check_22f965fc617c_40 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第十二条（节选）　在任职期间享受同级国家工作人员的政治待遇和工资福利待遇。
特定人享有权益或待遇的条件
-/
def check_8d80eb2d91e9_12 : Rule :=
  ⟨"在任职期间", "本分句依上下文确定的适用主体", "", "同级国家工作人员的政治待遇和工资福利待遇", .right⟩
theorem rule_8d80eb2d91e9_12 (e : Evidence) :
    review check_8d80eb2d91e9_12 e = outcome check_8d80eb2d91e9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d80eb2d91e9_12.context = .yes ∧ e.party check_8d80eb2d91e9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d80eb2d91e9_12.action = .yes ∧ qualification check_8d80eb2d91e9_12 e = .yes :=
  review_iff check_8d80eb2d91e9_12 e
example : tests check_8d80eb2d91e9_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十三条（节选）　民族乡兴办企业，可按国家和省的有关规定享受税收减免优惠待遇。
特定人享有权益或待遇的条件
-/
def check_8d80eb2d91e9_23 : Rule :=
  ⟨"民族乡兴办企业", "可按国家和省的有关规定", "", "税收减免优惠待遇", .right⟩
theorem rule_8d80eb2d91e9_23 (e : Evidence) :
    review check_8d80eb2d91e9_23 e = outcome check_8d80eb2d91e9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d80eb2d91e9_23.context = .yes ∧ e.party check_8d80eb2d91e9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d80eb2d91e9_23.action = .yes ∧ qualification check_8d80eb2d91e9_23 e = .yes :=
  review_iff check_8d80eb2d91e9_23 e
example : tests check_8d80eb2d91e9_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第十九条（节选）　合作区内的企业享有国家、省、市人民政府给予合作区的一切优惠待遇。
特定人享有权益或待遇的条件
-/
def check_dbb87c3a9025_19 : Rule :=
  ⟨"本条适用范围与共同条件", "合作区内的企业", "", "国家、省、市人民政府给予合作区的一切优惠待遇", .right⟩
theorem rule_dbb87c3a9025_19 (e : Evidence) :
    review check_dbb87c3a9025_19 e = outcome check_dbb87c3a9025_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbb87c3a9025_19.context = .yes ∧ e.party check_dbb87c3a9025_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbb87c3a9025_19.action = .yes ∧ qualification check_dbb87c3a9025_19 e = .yes :=
  review_iff check_dbb87c3a9025_19 e
example : tests check_dbb87c3a9025_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
