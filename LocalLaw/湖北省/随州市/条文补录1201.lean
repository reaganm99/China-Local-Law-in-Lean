import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第四十条（节选）　业主专有部分出现危害或者可能危害公共安全、影响观瞻、妨碍公共利益以及影响物业正常使用情形时，业主应当及时维修养护，
及时办理
-/
def check_9f9e3262f5df_40 : Rule := ⟨.time, "业主专有部分出现危害或者可能危害公共安全、影响观瞻、妨碍公共利益以及影响物业正常使用情形时，业主", "及时", "维修养护"⟩
theorem rule_9f9e3262f5df_40 (e : Evidence) :
    review check_9f9e3262f5df_40 e = .complete ↔ fulfilled check_9f9e3262f5df_40 e :=
  complete_iff check_9f9e3262f5df_40 e
example : tests check_9f9e3262f5df_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第二十五条（节选）　水污染物排放单位应当按照国家和省有关规定设置、监测、管理排污口，
依指定依据办理
-/
def check_df40b98d88bb_25 : Rule := ⟨.basis, "水污染物排放单位", "按照国家和省有关规定", "设置、监测、管理排污口"⟩
theorem rule_df40b98d88bb_25 (e : Evidence) :
    review check_df40b98d88bb_25 e = .complete ↔ fulfilled check_df40b98d88bb_25 e :=
  complete_iff check_df40b98d88bb_25 e
example : tests check_df40b98d88bb_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第二十八条（节选）　属于违法行为，不听劝阻或者制止无效的，应当及时报告有关行政执法单位。
及时办理
-/
def check_33408a3b4faf_28 : Rule := ⟨.time, "属于违法行为，不听劝阻或者制止无效的，", "及时", "报告有关行政执法单位"⟩
theorem rule_33408a3b4faf_28 (e : Evidence) :
    review check_33408a3b4faf_28 e = .complete ↔ fulfilled check_33408a3b4faf_28 e :=
  complete_iff check_33408a3b4faf_28 e
example : tests check_33408a3b4faf_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第十八条（节选）　道路停车泊位评估调整情况应当及时向社会公布。
及时办理
-/
def check_daadd49ada24_18 : Rule := ⟨.time, "道路停车泊位评估调整情况", "及时", "向社会公布"⟩
theorem rule_daadd49ada24_18 (e : Evidence) :
    review check_daadd49ada24_18 e = .complete ↔ fulfilled check_daadd49ada24_18 e :=
  complete_iff check_daadd49ada24_18 e
example : tests check_daadd49ada24_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第三十七条（节选）　公安机关交通管理部门扣留电动自行车，应当当场出具凭证，
当场办理
-/
def check_fb02ac69ccf7_37 : Rule := ⟨.time, "公安机关交通管理部门扣留电动自行车，", "当场", "出具凭证"⟩
theorem rule_fb02ac69ccf7_37 (e : Evidence) :
    review check_fb02ac69ccf7_37 e = .complete ↔ fulfilled check_fb02ac69ccf7_37 e :=
  complete_iff check_fb02ac69ccf7_37 e
example : tests check_fb02ac69ccf7_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第十条（节选）　自然资源和城乡建设部门应当会同同级财政、生态环境部门对矿山生态修复基金计提、使用情况进行监督检查。
会同办理
-/
def check_36ecfb962fd3_10 : Rule := ⟨.joint, "自然资源和城乡建设部门", "会同同级财政、生态环境部门", "对矿山生态修复基金计提、使用情况进行监督检查"⟩
theorem rule_36ecfb962fd3_10 (e : Evidence) :
    review check_36ecfb962fd3_10 e = .complete ↔ fulfilled check_36ecfb962fd3_10 e :=
  complete_iff check_36ecfb962fd3_10 e
example : tests check_36ecfb962fd3_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
