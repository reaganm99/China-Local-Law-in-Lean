import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第十五条（节选）　从事养殖生产应当保护水域生态环境，
首项明确行为的履行义务
-/
def check_10943c2a2fd2_15 : Rule :=
  ⟨"从事养殖生产", "本分句依上下文确定的适用主体", "", "保护水域生态环境", .duty⟩
theorem rule_10943c2a2fd2_15 (e : Evidence) :
    review check_10943c2a2fd2_15 e = outcome check_10943c2a2fd2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_10943c2a2fd2_15.context = .yes ∧ e.party check_10943c2a2fd2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10943c2a2fd2_15.action = .yes ∧ qualification check_10943c2a2fd2_15 e = .yes :=
  review_iff check_10943c2a2fd2_15 e
example : tests check_10943c2a2fd2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第四十八条（节选）　卫生健康、民政、市场监管、医疗保障等部门应当加快推进医疗卫生与养老服务融合发展，
首项明确行为的履行义务
-/
def check_f429f881d0e9_48 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、民政、市场监管、医疗保障等部门", "", "加快推进医疗卫生与养老服务融合发展", .duty⟩
theorem rule_f429f881d0e9_48 (e : Evidence) :
    review check_f429f881d0e9_48 e = outcome check_f429f881d0e9_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_f429f881d0e9_48.context = .yes ∧ e.party check_f429f881d0e9_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f429f881d0e9_48.action = .yes ∧ qualification check_f429f881d0e9_48 e = .yes :=
  review_iff check_f429f881d0e9_48 e
example : tests check_f429f881d0e9_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第五十九条（节选）　民政、市场监管、应急管理、卫生健康等部门及消防救援机构应当对养老机构的工作人员进行安全宣传教育，
首项明确行为的履行义务
-/
def check_f429f881d0e9_59 : Rule :=
  ⟨"本条适用范围与共同条件", "民政、市场监管、应急管理、卫生健康等部门及消防救援机构", "", "对养老机构的工作人员进行安全宣传教育", .duty⟩
theorem rule_f429f881d0e9_59 (e : Evidence) :
    review check_f429f881d0e9_59 e = outcome check_f429f881d0e9_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_f429f881d0e9_59.context = .yes ∧ e.party check_f429f881d0e9_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f429f881d0e9_59.action = .yes ∧ qualification check_f429f881d0e9_59 e = .yes :=
  review_iff check_f429f881d0e9_59 e
example : tests check_f429f881d0e9_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第二十七条（节选）　市级历史文化名镇、名村和传统村落的保护责任人应当依法落实消防安全责任，
首项明确行为的履行义务
-/
def check_9df9ff1376d5_27 : Rule :=
  ⟨"本条适用范围与共同条件", "市级历史文化名镇、名村和传统村落的保护责任人", "依法", "落实消防安全责任", .duty⟩
theorem rule_9df9ff1376d5_27 (e : Evidence) :
    review check_9df9ff1376d5_27 e = outcome check_9df9ff1376d5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9df9ff1376d5_27.context = .yes ∧ e.party check_9df9ff1376d5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9df9ff1376d5_27.action = .yes ∧ qualification check_9df9ff1376d5_27 e = .yes :=
  review_iff check_9df9ff1376d5_27 e
example : tests check_9df9ff1376d5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第三十八条（节选）　施工期间，市政排水与污水处理设施运行维护单位应当指派专业人员对建设、施工单位就实施保护方案的情况进行现场指导和监督，
首项明确行为的履行义务
-/
def check_c61c57343173_38 : Rule :=
  ⟨"施工期间", "市政排水与污水处理设施运行维护单位", "", "指派专业人员对建设、施工单位就实施保护方案的情况进行现场指导和监督", .duty⟩
theorem rule_c61c57343173_38 (e : Evidence) :
    review check_c61c57343173_38 e = outcome check_c61c57343173_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61c57343173_38.context = .yes ∧ e.party check_c61c57343173_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61c57343173_38.action = .yes ∧ qualification check_c61c57343173_38 e = .yes :=
  review_iff check_c61c57343173_38 e
example : tests check_c61c57343173_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第四十八条（节选）　驾驶员应当服从和配合公安机关的客运出租汽车治安管理，
首项明确行为的履行义务
-/
def check_113683b3c590_48 : Rule :=
  ⟨"驾驶员", "本分句依上下文确定的适用主体", "", "服从和配合公安机关的客运出租汽车治安管理", .duty⟩
theorem rule_113683b3c590_48 (e : Evidence) :
    review check_113683b3c590_48 e = outcome check_113683b3c590_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_113683b3c590_48.context = .yes ∧ e.party check_113683b3c590_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_113683b3c590_48.action = .yes ∧ qualification check_113683b3c590_48 e = .yes :=
  review_iff check_113683b3c590_48 e
example : tests check_113683b3c590_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十二条（节选）　企业应当依法提取职工教育培训经费，
首项明确行为的履行义务
-/
def check_b038cac912cf_32 : Rule :=
  ⟨"本条适用范围与共同条件", "企业", "依法", "提取职工教育培训经费", .duty⟩
theorem rule_b038cac912cf_32 (e : Evidence) :
    review check_b038cac912cf_32 e = outcome check_b038cac912cf_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b038cac912cf_32.context = .yes ∧ e.party check_b038cac912cf_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b038cac912cf_32.action = .yes ∧ qualification check_b038cac912cf_32 e = .yes :=
  review_iff check_b038cac912cf_32 e
example : tests check_b038cac912cf_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四十一条（节选）　市和区(市)县人民政府应当开发公益性岗位，
首项明确行为的履行义务
-/
def check_b038cac912cf_41 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区(市)县人民政府", "", "开发公益性岗位", .duty⟩
theorem rule_b038cac912cf_41 (e : Evidence) :
    review check_b038cac912cf_41 e = outcome check_b038cac912cf_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_b038cac912cf_41.context = .yes ∧ e.party check_b038cac912cf_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b038cac912cf_41.action = .yes ∧ qualification check_b038cac912cf_41 e = .yes :=
  review_iff check_b038cac912cf_41 e
example : tests check_b038cac912cf_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第三十五条（节选）　遇重污染天气时，建设单位和施工单位应当按照市和区（市）县人民政府制定的重污染天气应急预案，
首项明确行为的履行义务
-/
def check_d299359a93b4_35 : Rule :=
  ⟨"遇重污染天气时", "建设单位和施工单位", "", "按照市和区（市）县人民政府制定的重污染天气应急预案", .duty⟩
theorem rule_d299359a93b4_35 (e : Evidence) :
    review check_d299359a93b4_35 e = outcome check_d299359a93b4_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d299359a93b4_35.context = .yes ∧ e.party check_d299359a93b4_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d299359a93b4_35.action = .yes ∧ qualification check_d299359a93b4_35 e = .yes :=
  review_iff check_d299359a93b4_35 e
example : tests check_d299359a93b4_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第三十一条（节选）　市和区（市）县人民政府及其有关部门应当推动数据领域科技创新平台建设，
首项明确行为的履行义务
-/
def check_d102e837a934_31 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区（市）县人民政府及其有关部门", "", "推动数据领域科技创新平台建设", .duty⟩
theorem rule_d102e837a934_31 (e : Evidence) :
    review check_d102e837a934_31 e = outcome check_d102e837a934_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d102e837a934_31.context = .yes ∧ e.party check_d102e837a934_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d102e837a934_31.action = .yes ∧ qualification check_d102e837a934_31 e = .yes :=
  review_iff check_d102e837a934_31 e
example : tests check_d102e837a934_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第三十八条（节选）　可回收物和有害垃圾应当按照收集单位与生活垃圾分类管理责任人约定的时间定期收集，
首项明确行为的履行义务
-/
def check_2a90d6335968_38 : Rule :=
  ⟨"可回收物和有害垃圾", "本分句依上下文确定的适用主体", "", "按照收集单位与生活垃圾分类管理责任人约定的时间定期收集", .duty⟩
theorem rule_2a90d6335968_38 (e : Evidence) :
    review check_2a90d6335968_38 e = outcome check_2a90d6335968_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a90d6335968_38.context = .yes ∧ e.party check_2a90d6335968_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a90d6335968_38.action = .yes ∧ qualification check_2a90d6335968_38 e = .yes :=
  review_iff check_2a90d6335968_38 e
example : tests check_2a90d6335968_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第十九条（节选）　加强地下水资源管理，严禁擅自开采地下水和自建设施取水，
首项明确行为的禁止行为
-/
def check_62f076ed3d17_19 : Rule :=
  ⟨"加强地下水资源管理，", "本分句依上下文确定的适用主体", "擅自", "开采地下水和自建设施取水", .ban⟩
theorem rule_62f076ed3d17_19 (e : Evidence) :
    review check_62f076ed3d17_19 e = outcome check_62f076ed3d17_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_62f076ed3d17_19.context = .yes ∧ e.party check_62f076ed3d17_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62f076ed3d17_19.action = .yes ∧ qualification check_62f076ed3d17_19 e = .yes :=
  review_iff check_62f076ed3d17_19 e
example : tests check_62f076ed3d17_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
