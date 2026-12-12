import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第三十五条（节选）　市政、公用、电力、电信、河渠、绿化工程建设与养护产生的污泥、渣土、枝叶等废弃物，施工单位应当及时清除。
履行时间限定核对
-/
def check_093afb1bf54f_35 : Rule :=
  ⟨"市政、公用、电力、电信、河渠、绿化工程建设与养护产生的污泥、渣土、枝叶等废弃物，施工单位应当", "清除", .timely, none⟩
theorem rule_093afb1bf54f_35 (e : Evidence) :
    review check_093afb1bf54f_35 e = .met ↔ fulfilled check_093afb1bf54f_35 e :=
  met_iff check_093afb1bf54f_35 e
example : tests check_093afb1bf54f_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第十七条（节选）　对危害邙山陵墓群本体，破坏邙山陵墓群历史风貌，与邙山陵墓群保护展示不相协调的现有建筑物、构筑物，当地人民政府应当及时调查处理，
履行时间限定核对
-/
def check_662c775b5d3c_17 : Rule :=
  ⟨"对危害邙山陵墓群本体，破坏邙山陵墓群历史风貌，与邙山陵墓群保护展示不相协调的现有建筑物、构筑物，当地人民政府应当", "调查处理", .timely, none⟩
theorem rule_662c775b5d3c_17 (e : Evidence) :
    review check_662c775b5d3c_17 e = .met ↔ fulfilled check_662c775b5d3c_17 e :=
  met_iff check_662c775b5d3c_17 e
example : tests check_662c775b5d3c_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第十四条（节选）　隋唐洛阳城遗址涉及危害遗址本体、破坏遗址历史风貌、与遗址保护展示不相协调的现有建筑物、构筑物，当地人民政府应当及时调查处理，
履行时间限定核对
-/
def check_8c0e0afa0314_14 : Rule :=
  ⟨"隋唐洛阳城遗址涉及危害遗址本体、破坏遗址历史风貌、与遗址保护展示不相协调的现有建筑物、构筑物，当地人民政府应当", "调查处理", .timely, none⟩
theorem rule_8c0e0afa0314_14 (e : Evidence) :
    review check_8c0e0afa0314_14 e = .met ↔ fulfilled check_8c0e0afa0314_14 e :=
  met_iff check_8c0e0afa0314_14 e
example : tests check_8c0e0afa0314_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
