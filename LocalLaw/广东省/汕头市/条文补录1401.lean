import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第十条（节选）　建筑施工单位排放建筑施工噪声，应当符合国家规定的建筑施工场界噪声排放标准。
标准规范核对
-/
def check_5c10fbd45c80_10 : Rule := ⟨.technical, "建筑施工单位排放建筑施工噪声，", "符合", "国家规定的建筑施工场界噪声排放标准", []⟩
theorem rule_5c10fbd45c80_10 (e : Evidence) :
    review check_5c10fbd45c80_10 e = .unmet ↔ gap check_5c10fbd45c80_10 e :=
  gap_iff check_5c10fbd45c80_10 e
example : tests check_5c10fbd45c80_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第九条（节选）　城市供水设施的建设，应当符合城市供水发展专项规划的要求。
规划方案核对
-/
def check_1483ca679844_9 : Rule := ⟨.planning, "城市供水设施的建设，", "符合", "城市供水发展专项规划的要求", []⟩
theorem rule_1483ca679844_9 (e : Evidence) :
    review check_1483ca679844_9 e = .unmet ↔ gap check_1483ca679844_9 e :=
  gap_iff check_1483ca679844_9 e
example : tests check_1483ca679844_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第二十五条（节选）　城市供水原水水质应当符合国家生活饮用水水源水质标准。
标准规范核对
-/
def check_1483ca679844_25 : Rule := ⟨.technical, "城市供水原水水质", "符合", "国家生活饮用水水源水质标准", []⟩
theorem rule_1483ca679844_25 (e : Evidence) :
    review check_1483ca679844_25 e = .unmet ↔ gap check_1483ca679844_25 e :=
  gap_iff check_1483ca679844_25 e
example : tests check_1483ca679844_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第九条（节选）　建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、住宅小区等应当符合城市容貌标准，
标准规范核对
-/
def check_e05c9160648f_9 : Rule := ⟨.technical, "建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、住宅小区等", "符合", "城市容貌标准", []⟩
theorem rule_e05c9160648f_9 (e : Evidence) :
    review check_e05c9160648f_9 e = .unmet ↔ gap check_e05c9160648f_9 e :=
  gap_iff check_e05c9160648f_9 e
example : tests check_e05c9160648f_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第八条（节选）　开发旅游资源应当符合本市旅游资源保护和开发规划，
规划方案核对
-/
def check_80080adb45c9_8 : Rule := ⟨.planning, "开发旅游资源", "符合", "本市旅游资源保护和开发规划", []⟩
theorem rule_80080adb45c9_8 (e : Evidence) :
    review check_80080adb45c9_8 e = .unmet ↔ gap check_80080adb45c9_8 e :=
  gap_iff check_80080adb45c9_8 e
example : tests check_80080adb45c9_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第十五条（节选）　电力设施建设应当符合电力设施建设规划，
规划方案核对
-/
def check_efe8b96558f0_15 : Rule := ⟨.planning, "电力设施建设", "符合", "电力设施建设规划", []⟩
theorem rule_efe8b96558f0_15 (e : Evidence) :
    review check_efe8b96558f0_15 e = .unmet ↔ gap check_efe8b96558f0_15 e :=
  gap_iff check_efe8b96558f0_15 e
example : tests check_efe8b96558f0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
