import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第二十九条（节选）　有条件的公园应当合理设置机动车和非机动车停车位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e469d20e0ef2_29 : Rule :=
  ⟨"有条件的公园", "本分句依上下文确定的适用主体", "", "合理设置机动车和非机动车停车位", .duty⟩
theorem rule_e469d20e0ef2_29 (e : Evidence) :
    review check_e469d20e0ef2_29 e = outcome check_e469d20e0ef2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e469d20e0ef2_29.context = .yes ∧ e.party check_e469d20e0ef2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e469d20e0ef2_29.action = .yes ∧ qualification check_e469d20e0ef2_29 e = .yes :=
  review_iff check_e469d20e0ef2_29 e
example : tests check_e469d20e0ef2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第二十一条（节选）　公园、广场沿街部分，城市主要道路两侧沿线单位，除有特殊安全需要外，应当实施开放式绿化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c638dae2c9b7_21 : Rule :=
  ⟨"公园、广场沿街部分，城市主要道路两侧沿线单位，除有特殊安全需要外，", "本分句依上下文确定的适用主体", "", "实施开放式绿化", .duty⟩
theorem rule_c638dae2c9b7_21 (e : Evidence) :
    review check_c638dae2c9b7_21 e = outcome check_c638dae2c9b7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c638dae2c9b7_21.context = .yes ∧ e.party check_c638dae2c9b7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c638dae2c9b7_21.action = .yes ∧ qualification check_c638dae2c9b7_21 e = .yes :=
  review_iff check_c638dae2c9b7_21 e
example : tests check_c638dae2c9b7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第三十二条（节选）　在城市道路绿化带增设道路出入口的，市、县（市）城乡规划部门审批时，应当征求同级城市绿化行政主管部门和公安机关交通管理部门意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c638dae2c9b7_32 : Rule :=
  ⟨"在城市道路绿化带增设道路出入口的，市、县（市）城乡规划部门审批时，", "本分句依上下文确定的适用主体", "", "征求同级城市绿化行政主管部门和公安机关交通管理部门意见", .duty⟩
theorem rule_c638dae2c9b7_32 (e : Evidence) :
    review check_c638dae2c9b7_32 e = outcome check_c638dae2c9b7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_c638dae2c9b7_32.context = .yes ∧ e.party check_c638dae2c9b7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c638dae2c9b7_32.action = .yes ∧ qualification check_c638dae2c9b7_32 e = .yes :=
  review_iff check_c638dae2c9b7_32 e
example : tests check_c638dae2c9b7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第十六条（节选）　淮阳龙湖保护区内的水体水域、地形地貌、野生动物、植物植被和历史文化资源，应当严格保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9205a9b4e796_16 : Rule :=
  ⟨"淮阳龙湖保护区内的水体水域、地形地貌、野生动物、植物植被和历史文化资源，", "本分句依上下文确定的适用主体", "", "严格保护", .duty⟩
theorem rule_9205a9b4e796_16 (e : Evidence) :
    review check_9205a9b4e796_16 e = outcome check_9205a9b4e796_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9205a9b4e796_16.context = .yes ∧ e.party check_9205a9b4e796_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9205a9b4e796_16.action = .yes ∧ qualification check_9205a9b4e796_16 e = .yes :=
  review_iff check_9205a9b4e796_16 e
example : tests check_9205a9b4e796_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第十九条（节选）　林业、渔业行政主管部门应当定期组织或者委托相关科学研究机构对野生动物及其栖息地状况进行调查、监测和评估，并建立健全野生动物及其栖息地档案和野生动物救护制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9205a9b4e796_19 : Rule :=
  ⟨"林业、渔业行政主管部门", "林业、渔业行政主管部门", "定期", "组织或者委托相关科学研究机构对野生动物及其栖息地状况进行调查、监测和评估，并建立健全野生动物及其栖息地档案和野生动物救护制度", .duty⟩
theorem rule_9205a9b4e796_19 (e : Evidence) :
    review check_9205a9b4e796_19 e = outcome check_9205a9b4e796_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9205a9b4e796_19.context = .yes ∧ e.party check_9205a9b4e796_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9205a9b4e796_19.action = .yes ∧ qualification check_9205a9b4e796_19 e = .yes :=
  review_iff check_9205a9b4e796_19 e
example : tests check_9205a9b4e796_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第三十八条（节选）　需要优先过闸的船舶应当提供相关证明，并服从船闸管理单位的调度指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8893af754f2_38 : Rule :=
  ⟨"需要优先过闸的船舶", "本分句依上下文确定的适用主体", "", "提供相关证明，并服从船闸管理单位的调度指挥", .duty⟩
theorem rule_d8893af754f2_38 (e : Evidence) :
    review check_d8893af754f2_38 e = outcome check_d8893af754f2_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8893af754f2_38.context = .yes ∧ e.party check_d8893af754f2_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8893af754f2_38.action = .yes ∧ qualification check_d8893af754f2_38 e = .yes :=
  review_iff check_d8893af754f2_38 e
example : tests check_d8893af754f2_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十三条（节选）　农高区应当加强农村土地整理和农用地科学安全利用，推进化肥、农药减量增效和病虫草害绿色防控，推广深耕深松、秸秆还田、增施有机肥、测土配方施肥等土壤培肥方式，提升耕地质量，改善农业生产条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35dabc10bc83_23 : Rule :=
  ⟨"农高区", "本分句依上下文确定的适用主体", "", "加强农村土地整理和农用地科学安全利用，推进化肥、农药减量增效和病虫草害绿色防控，推广深耕深松、秸秆还田、增施有机肥、测土配方施肥等土壤培肥方式，提升耕地质量，改善农业生产条件", .duty⟩
theorem rule_35dabc10bc83_23 (e : Evidence) :
    review check_35dabc10bc83_23 e = outcome check_35dabc10bc83_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_35dabc10bc83_23.context = .yes ∧ e.party check_35dabc10bc83_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35dabc10bc83_23.action = .yes ∧ qualification check_35dabc10bc83_23 e = .yes :=
  review_iff check_35dabc10bc83_23 e
example : tests check_35dabc10bc83_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十五条（节选）　农高区应当结合产业基础、资源禀赋和区位条件，重点发展小麦主导产业，统筹兼顾玉米、甘薯等其他粮食产业，融合发展绿色中药、生物医药为主的医药产业集群和农业科技服务、电子商务等现代农业服务业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35dabc10bc83_25 : Rule :=
  ⟨"农高区", "本分句依上下文确定的适用主体", "", "结合产业基础、资源禀赋和区位条件，重点发展小麦主导产业，统筹兼顾玉米、甘薯等其他粮食产业，融合发展绿色中药、生物医药为主的医药产业集群和农业科技服务、电子商务等现代农业服务业", .duty⟩
theorem rule_35dabc10bc83_25 (e : Evidence) :
    review check_35dabc10bc83_25 e = outcome check_35dabc10bc83_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_35dabc10bc83_25.context = .yes ∧ e.party check_35dabc10bc83_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35dabc10bc83_25.action = .yes ∧ qualification check_35dabc10bc83_25 e = .yes :=
  review_iff check_35dabc10bc83_25 e
example : tests check_35dabc10bc83_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
