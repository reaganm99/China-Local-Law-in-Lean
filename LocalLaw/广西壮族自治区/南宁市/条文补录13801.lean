import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第十七条（节选）　未按建设条件意见书配套建设中小学校、幼儿园的住宅建设项目，自然资源、住房和城乡建设等主管部门和相对集中行政审批部门依法不得办理项目后续相关手续。
适用语境与禁止行为
-/
def check_b0480dd66ff8_17 : Rule :=
  ⟨"未按建设条件意见书配套建设中小学校、幼儿园的住宅建设项目", "自然资源、住房和城乡建设等主管部门和相对集中行政审批部门依法", "", "办理项目后续相关手续", .ban⟩
theorem rule_b0480dd66ff8_17 (e : Evidence) :
    review check_b0480dd66ff8_17 e = outcome check_b0480dd66ff8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0480dd66ff8_17.context = .yes ∧ e.party check_b0480dd66ff8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0480dd66ff8_17.action = .yes ∧ qualification check_b0480dd66ff8_17 e = .yes :=
  review_iff check_b0480dd66ff8_17 e
example : tests check_b0480dd66ff8_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第十七条（节选）　湿地公园应当划定保育区。
适用语境与履行义务
-/
def check_73f5c7c48a90_17 : Rule :=
  ⟨"湿地公园", "湿地公园", "", "划定保育区", .duty⟩
theorem rule_73f5c7c48a90_17 (e : Evidence) :
    review check_73f5c7c48a90_17 e = outcome check_73f5c7c48a90_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_73f5c7c48a90_17.context = .yes ∧ e.party check_73f5c7c48a90_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73f5c7c48a90_17.action = .yes ∧ qualification check_73f5c7c48a90_17 e = .yes :=
  review_iff check_73f5c7c48a90_17 e
example : tests check_73f5c7c48a90_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第二十一条（节选）　有关部门和管理机构对监测获取的湿地相关数据，应当有效集成、互联共享。
适用语境与履行义务
-/
def check_73f5c7c48a90_21 : Rule :=
  ⟨"有关部门和管理机构对监测获取的湿地相关数据", "有关部门和管理机构对监测获取的湿地相关数据", "", "有效集成、互联共享", .duty⟩
theorem rule_73f5c7c48a90_21 (e : Evidence) :
    review check_73f5c7c48a90_21 e = outcome check_73f5c7c48a90_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_73f5c7c48a90_21.context = .yes ∧ e.party check_73f5c7c48a90_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73f5c7c48a90_21.action = .yes ∧ qualification check_73f5c7c48a90_21 e = .yes :=
  review_iff check_73f5c7c48a90_21 e
example : tests check_73f5c7c48a90_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第三十二条（节选）　在湿地公园内从事经营、服务活动的，应该符合湿地公园规划和相关规定，不得乱搭建、乱摆放。
适用语境与禁止行为
-/
def check_73f5c7c48a90_32 : Rule :=
  ⟨"在湿地公园内从事经营、服务活动的，应该符合湿地公园规划和相关规定", "在湿地公园内从事经营、服务活动的，应该符合湿地公园规划和相关规定", "", "乱搭建、乱摆放", .ban⟩
theorem rule_73f5c7c48a90_32 (e : Evidence) :
    review check_73f5c7c48a90_32 e = outcome check_73f5c7c48a90_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_73f5c7c48a90_32.context = .yes ∧ e.party check_73f5c7c48a90_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73f5c7c48a90_32.action = .yes ∧ qualification check_73f5c7c48a90_32 e = .yes :=
  review_iff check_73f5c7c48a90_32 e
example : tests check_73f5c7c48a90_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第十三条（节选）　对自愿实行火葬的，应予以支持，他人不得干涉。
适用语境与禁止行为
-/
def check_cb2c1575f409_13 : Rule :=
  ⟨"对自愿实行火葬的，应予以支持", "他人", "", "干涉", .ban⟩
theorem rule_cb2c1575f409_13 (e : Evidence) :
    review check_cb2c1575f409_13 e = outcome check_cb2c1575f409_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb2c1575f409_13.context = .yes ∧ e.party check_cb2c1575f409_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb2c1575f409_13.action = .yes ∧ qualification check_cb2c1575f409_13 e = .yes :=
  review_iff check_cb2c1575f409_13 e
example : tests check_cb2c1575f409_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第十二条（节选）　民族地区学校的校舍、场地建设、教学实验仪器设备和图书资料装备应当达到国家规定的标准。
适用语境与履行义务
-/
def check_e5cc2164df2d_12 : Rule :=
  ⟨"民族地区学校的校舍、场地建设、教学实验仪器设备和图书资料装备", "民族地区学校的校舍、场地建设、教学实验仪器设备和图书资料装备", "", "达到国家规定的标准", .duty⟩
theorem rule_e5cc2164df2d_12 (e : Evidence) :
    review check_e5cc2164df2d_12 e = outcome check_e5cc2164df2d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5cc2164df2d_12.context = .yes ∧ e.party check_e5cc2164df2d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5cc2164df2d_12.action = .yes ∧ qualification check_e5cc2164df2d_12 e = .yes :=
  review_iff check_e5cc2164df2d_12 e
example : tests check_e5cc2164df2d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第十八条（节选）　县（市、区）人民政府可以根据本地实际，制定本行政区域献血者的优待办法。
适用语境与选择办理
-/
def check_5e714a29ce6d_18 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "根据本地实际，制定本行政区域献血者的优待办法", .choice⟩
theorem rule_5e714a29ce6d_18 (e : Evidence) :
    review check_5e714a29ce6d_18 e = outcome check_5e714a29ce6d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e714a29ce6d_18.context = .yes ∧ e.party check_5e714a29ce6d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e714a29ce6d_18.action = .yes ∧ qualification check_5e714a29ce6d_18 e = .yes :=
  review_iff check_5e714a29ce6d_18 e
example : tests check_5e714a29ce6d_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第四条（节选）　经市人民政府同意，经济技术开发区可以采取“一区多园”的方式进行建设和管理。
适用语境与选择办理
-/
def check_be165f0c0486_4 : Rule :=
  ⟨"经市人民政府同意", "经济技术开发区", "", "采取“一区多园”的方式进行建设和管理", .choice⟩
theorem rule_be165f0c0486_4 (e : Evidence) :
    review check_be165f0c0486_4 e = outcome check_be165f0c0486_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_be165f0c0486_4.context = .yes ∧ e.party check_be165f0c0486_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be165f0c0486_4.action = .yes ∧ qualification check_be165f0c0486_4 e = .yes :=
  review_iff check_be165f0c0486_4 e
example : tests check_be165f0c0486_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
