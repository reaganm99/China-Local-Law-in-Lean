import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第三十七条（节选）　鼓励专用停车场在具备保障安全、满足自身停车需求的前提下向公众开放，可以实行错时有偿共享停车。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bd7a1e7e2e0_37 : Rule :=
  ⟨"鼓励专用停车场在具备保障安全、满足自身停车需求的前提下向公众开放，", "本分句依上下文确定的适用主体", "", "实行错时有偿共享停车", .choice⟩
theorem rule_1bd7a1e7e2e0_37 (e : Evidence) :
    review check_1bd7a1e7e2e0_37 e = outcome check_1bd7a1e7e2e0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bd7a1e7e2e0_37.context = .yes ∧ e.party check_1bd7a1e7e2e0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bd7a1e7e2e0_37.action = .yes ∧ qualification check_1bd7a1e7e2e0_37 e = .yes :=
  review_iff check_1bd7a1e7e2e0_37 e
example : tests check_1bd7a1e7e2e0_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第十六条（节选）　在城市公共供水管网覆盖范围内的建设工程开工前，建设单位应当到供水单位查明地下供水管网情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_331ac3496683_16 : Rule :=
  ⟨"在城市公共供水管网覆盖范围内的建设工程开工前", "建设单位", "", "到供水单位查明地下供水管网情况", .duty⟩
theorem rule_331ac3496683_16 (e : Evidence) :
    review check_331ac3496683_16 e = outcome check_331ac3496683_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_331ac3496683_16.context = .yes ∧ e.party check_331ac3496683_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_331ac3496683_16.action = .yes ∧ qualification check_331ac3496683_16 e = .yes :=
  review_iff check_331ac3496683_16 e
example : tests check_331ac3496683_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第十七条（节选）　建设供水工程应当同步建设消火栓、消防控制阀门等消防供水设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_331ac3496683_17 : Rule :=
  ⟨"建设供水工程", "本分句依上下文确定的适用主体", "同步", "建设消火栓、消防控制阀门等消防供水设施", .duty⟩
theorem rule_331ac3496683_17 (e : Evidence) :
    review check_331ac3496683_17 e = outcome check_331ac3496683_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_331ac3496683_17.context = .yes ∧ e.party check_331ac3496683_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_331ac3496683_17.action = .yes ∧ qualification check_331ac3496683_17 e = .yes :=
  review_iff check_331ac3496683_17 e
example : tests check_331ac3496683_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第二十四条（节选）　收到报告、举报的部门对职责范围内的举报事项应当依法组织核查、调查和处理，并为举报者采取保密措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3518b1c0700_24 : Rule :=
  ⟨"收到报告、举报的部门对职责范围内的举报事项", "收到报告、举报的部门对职责范围内的举报事项", "依法", "组织核查、调查和处理，并为举报者采取保密措施", .duty⟩
theorem rule_a3518b1c0700_24 (e : Evidence) :
    review check_a3518b1c0700_24 e = outcome check_a3518b1c0700_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3518b1c0700_24.context = .yes ∧ e.party check_a3518b1c0700_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3518b1c0700_24.action = .yes ∧ qualification check_a3518b1c0700_24 e = .yes :=
  review_iff check_a3518b1c0700_24 e
example : tests check_a3518b1c0700_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第十四条（节选）　新建、改建、扩建的各类房屋和依法申领建筑工程施工许可证的房屋装修工程，应当按照规定实施白蚁预防处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07aa9b60418a_14 : Rule :=
  ⟨"新建、改建、扩建的各类房屋和依法申领建筑工程施工许可证的房屋装修工程，", "本分句依上下文确定的适用主体", "", "按照规定实施白蚁预防处理", .duty⟩
theorem rule_07aa9b60418a_14 (e : Evidence) :
    review check_07aa9b60418a_14 e = outcome check_07aa9b60418a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_07aa9b60418a_14.context = .yes ∧ e.party check_07aa9b60418a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07aa9b60418a_14.action = .yes ∧ qualification check_07aa9b60418a_14 e = .yes :=
  review_iff check_07aa9b60418a_14 e
example : tests check_07aa9b60418a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第十六条（节选）　建筑幕墙工程竣工验收交付使用后，房屋使用安全责任人应当至少每十年进行一次安全性检测；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07aa9b60418a_16 : Rule :=
  ⟨"建筑幕墙工程竣工验收交付使用后", "房屋使用安全责任人", "", "至少每十年进行一次安全性检测", .duty⟩
theorem rule_07aa9b60418a_16 (e : Evidence) :
    review check_07aa9b60418a_16 e = outcome check_07aa9b60418a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_07aa9b60418a_16.context = .yes ∧ e.party check_07aa9b60418a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07aa9b60418a_16.action = .yes ∧ qualification check_07aa9b60418a_16 e = .yes :=
  review_iff check_07aa9b60418a_16 e
example : tests check_07aa9b60418a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第二十条（节选）　市、沿海县(市、区)人民政府应当规范养殖用地、用海管理，清理非法海水养殖，科学规划近海养殖，合理布局陆域工厂化养殖。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b89890049c7_20 : Rule :=
  ⟨"市、沿海县(市、区)人民政府", "市、沿海县(市、区)人民政府", "", "规范养殖用地、用海管理，清理非法海水养殖，科学规划近海养殖，合理布局陆域工厂化养殖", .duty⟩
theorem rule_3b89890049c7_20 (e : Evidence) :
    review check_3b89890049c7_20 e = outcome check_3b89890049c7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b89890049c7_20.context = .yes ∧ e.party check_3b89890049c7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b89890049c7_20.action = .yes ∧ qualification check_3b89890049c7_20 e = .yes :=
  review_iff check_3b89890049c7_20 e
example : tests check_3b89890049c7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第二十条（节选）　因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运营维护责任人应当按照海绵城市建设标准予以恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc5d019adc77_20 : Rule :=
  ⟨"因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的", "运营维护责任人", "", "按照海绵城市建设标准予以恢复", .duty⟩
theorem rule_dc5d019adc77_20 (e : Evidence) :
    review check_dc5d019adc77_20 e = outcome check_dc5d019adc77_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5d019adc77_20.context = .yes ∧ e.party check_dc5d019adc77_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5d019adc77_20.action = .yes ∧ qualification check_dc5d019adc77_20 e = .yes :=
  review_iff check_dc5d019adc77_20 e
example : tests check_dc5d019adc77_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第十八条（节选）　市、区（市）人民政府及其有关部门应当支持创办从事技术评估、技术经纪、科技咨询培训、科技企业孵化等服务的科技中介服务机构，为各类创新主体服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe5095ff7cc8_18 : Rule :=
  ⟨"市、区（市）人民政府及其有关部门", "市、区（市）人民政府及其有关部门", "", "支持创办从事技术评估、技术经纪、科技咨询培训、科技企业孵化等服务的科技中介服务机构，为各类创新主体服务", .duty⟩
theorem rule_fe5095ff7cc8_18 (e : Evidence) :
    review check_fe5095ff7cc8_18 e = outcome check_fe5095ff7cc8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe5095ff7cc8_18.context = .yes ∧ e.party check_fe5095ff7cc8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe5095ff7cc8_18.action = .yes ∧ qualification check_fe5095ff7cc8_18 e = .yes :=
  review_iff check_fe5095ff7cc8_18 e
example : tests check_fe5095ff7cc8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五十条（节选）　市人民政府应当推动实施开放包容、互惠共享的国际科技合作，融入全球创新网络，加强国际化科研环境建设，打造具有重要影响力的国际科技创新策源地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe5095ff7cc8_50 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "推动实施开放包容、互惠共享的国际科技合作，融入全球创新网络，加强国际化科研环境建设，打造具有重要影响力的国际科技创新策源地", .duty⟩
theorem rule_fe5095ff7cc8_50 (e : Evidence) :
    review check_fe5095ff7cc8_50 e = outcome check_fe5095ff7cc8_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe5095ff7cc8_50.context = .yes ∧ e.party check_fe5095ff7cc8_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe5095ff7cc8_50.action = .yes ∧ qualification check_fe5095ff7cc8_50 e = .yes :=
  review_iff check_fe5095ff7cc8_50 e
example : tests check_fe5095ff7cc8_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第十五条（节选）　饮用水水源保护区内的农产品生产者应当按照国家有关规定，安全、合理施用化肥，采用先进农业技术，减少化肥使用量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9ce413369ea_15 : Rule :=
  ⟨"饮用水水源保护区内的农产品生产者", "本分句依上下文确定的适用主体", "", "按照国家有关规定，安全、合理施用化肥，采用先进农业技术，减少化肥使用量", .duty⟩
theorem rule_d9ce413369ea_15 (e : Evidence) :
    review check_d9ce413369ea_15 e = outcome check_d9ce413369ea_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9ce413369ea_15.context = .yes ∧ e.party check_d9ce413369ea_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9ce413369ea_15.action = .yes ∧ qualification check_d9ce413369ea_15 e = .yes :=
  review_iff check_d9ce413369ea_15 e
example : tests check_d9ce413369ea_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
