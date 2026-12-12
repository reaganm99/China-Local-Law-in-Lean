import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第二十七条（节选）　化工园区属地人民政府、园区管理单位应当遵守生态环境保护和安全生产法律法规、国家标准以及政策要求，
规定要求核对
-/
def check_ca9bca9bef45_27 : Rule := ⟨.provisions, "化工园区属地人民政府、园区管理单位", "遵守", "生态环境保护和安全生产法律法规、国家标准以及政策要求", []⟩
theorem rule_ca9bca9bef45_27 (e : Evidence) :
    review check_ca9bca9bef45_27 e = .unmet ↔ gap check_ca9bca9bef45_27 e :=
  gap_iff check_ca9bca9bef45_27 e
example : tests check_ca9bca9bef45_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第三条（节选）　城市园林绿化应当坚持生态、景观、文化统一协调和节约资源的原则，
并列原则核对
-/
def check_76e0923632b9_3 : Rule := ⟨.principles, "城市园林绿化", "坚持", "生态", ["景观", "文化统一协调和节约资源"]⟩
theorem rule_76e0923632b9_3 (e : Evidence) :
    review check_76e0923632b9_3 e = .unmet ↔ gap check_76e0923632b9_3 e :=
  gap_iff check_76e0923632b9_3 e
example : tests check_76e0923632b9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第十三条（节选）　行道树栽植应当符合行车视线、行车净空、行人通行等交通安全要求。
规定要求核对
-/
def check_76e0923632b9_13 : Rule := ⟨.provisions, "行道树栽植", "符合", "行车视线、行车净空、行人通行等交通安全要求", []⟩
theorem rule_76e0923632b9_13 (e : Evidence) :
    review check_76e0923632b9_13 e = .unmet ↔ gap check_76e0923632b9_13 e :=
  gap_iff check_76e0923632b9_13 e
example : tests check_76e0923632b9_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第十六条（节选）　城市绿化工程的设计、施工，应当执行园林绿化工程设计规范和施工规程，
标准规范核对
-/
def check_76e0923632b9_16 : Rule := ⟨.technical, "城市绿化工程的设计、施工，", "执行", "园林绿化工程设计规范和施工规程", []⟩
theorem rule_76e0923632b9_16 (e : Evidence) :
    review check_76e0923632b9_16 e = .unmet ↔ gap check_76e0923632b9_16 e :=
  gap_iff check_76e0923632b9_16 e
example : tests check_76e0923632b9_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三十四条（节选）　嘉陵江及其支流沿岸的开发利用应当符合国土空间规划、城市设计和城市景观风貌保护专项规划，
规划方案核对
-/
def check_cff42ec3936d_34 : Rule := ⟨.planning, "嘉陵江及其支流沿岸的开发利用", "符合", "国土空间规划、城市设计和城市景观风貌保护专项规划", []⟩
theorem rule_cff42ec3936d_34 (e : Evidence) :
    review check_cff42ec3936d_34 e = .unmet ↔ gap check_cff42ec3936d_34 e :=
  gap_iff check_cff42ec3936d_34 e
example : tests check_cff42ec3936d_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第二十三条（节选）　驾驶列入国家工业和信息化部《道路机动车辆生产企业及产品公告》的两轮电动车、三轮电动车应当遵守国家法律法规关于机动车通行的有关规定。
规定要求核对
-/
def check_6e3f3fc1d996_23 : Rule := ⟨.provisions, "驾驶列入国家工业和信息化部《道路机动车辆生产企业及产品公告》的两轮电动车、三轮电动车", "遵守", "国家法律法规关于机动车通行的有关规定", []⟩
theorem rule_6e3f3fc1d996_23 (e : Evidence) :
    review check_6e3f3fc1d996_23 e = .unmet ↔ gap check_6e3f3fc1d996_23 e :=
  gap_iff check_6e3f3fc1d996_23 e
example : tests check_6e3f3fc1d996_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第二十四条（节选）　生活垃圾的收集应当坚持方便投放、防止污染环境的原则，
并列原则核对
-/
def check_421bb1e539e8_24 : Rule := ⟨.principles, "生活垃圾的收集", "坚持", "方便投放", ["防止污染环境"]⟩
theorem rule_421bb1e539e8_24 (e : Evidence) :
    review check_421bb1e539e8_24 e = .unmet ↔ gap check_421bb1e539e8_24 e :=
  gap_iff check_421bb1e539e8_24 e
example : tests check_421bb1e539e8_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第三十九条（节选）　垃圾处理场（站、厂）的设置应当符合城乡规划和环境保护的要求，
规定要求核对
-/
def check_421bb1e539e8_39 : Rule := ⟨.provisions, "垃圾处理场（站、厂）的设置", "符合", "城乡规划和环境保护的要求", []⟩
theorem rule_421bb1e539e8_39 (e : Evidence) :
    review check_421bb1e539e8_39 e = .unmet ↔ gap check_421bb1e539e8_39 e :=
  gap_iff check_421bb1e539e8_39 e
example : tests check_421bb1e539e8_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第三条（节选）　朱德纪念地保护工作应当坚持保护优先、合理利用、传承弘扬的原则。
并列原则核对
-/
def check_2e0867b974c7_3 : Rule := ⟨.principles, "朱德纪念地保护工作", "坚持", "保护优先", ["合理利用", "传承弘扬"]⟩
theorem rule_2e0867b974c7_3 (e : Evidence) :
    review check_2e0867b974c7_3 e = .unmet ↔ gap check_2e0867b974c7_3 e :=
  gap_iff check_2e0867b974c7_3 e
example : tests check_2e0867b974c7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第十一条（节选）　确需新建、扩建公共服务设施和纪念地保护配套建设工程的，应当符合保护规划要求，
规划方案核对
-/
def check_2e0867b974c7_11 : Rule := ⟨.planning, "确需新建、扩建公共服务设施和纪念地保护配套建设工程的，", "符合", "保护规划要求", []⟩
theorem rule_2e0867b974c7_11 (e : Evidence) :
    review check_2e0867b974c7_11 e = .unmet ↔ gap check_2e0867b974c7_11 e :=
  gap_iff check_2e0867b974c7_11 e
example : tests check_2e0867b974c7_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第九条（节选）　海绵城市建设专项规划应当符合国土空间总体规划要求，
规划方案核对
-/
def check_5e3af66f11c0_9 : Rule := ⟨.planning, "海绵城市建设专项规划", "符合", "国土空间总体规划要求", []⟩
theorem rule_5e3af66f11c0_9 (e : Evidence) :
    review check_5e3af66f11c0_9 e = .unmet ↔ gap check_5e3af66f11c0_9 e :=
  gap_iff check_5e3af66f11c0_9 e
example : tests check_5e3af66f11c0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
