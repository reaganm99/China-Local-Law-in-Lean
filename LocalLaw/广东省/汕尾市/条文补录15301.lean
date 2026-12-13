import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第十二条（节选）　县级人民政府和镇人民政府应当结合绿美汕尾生态建设和乡村振兴“连带成片”示范片区规划，高质量打造乡村绿美景观带；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e46446fe4ad_12 : Rule :=
  ⟨"县级人民政府和镇人民政府", "县级人民政府和镇人民政府", "", "结合绿美汕尾生态建设和乡村振兴“连带成片”示范片区规划，高质量打造乡村绿美景观带", .duty⟩
theorem rule_2e46446fe4ad_12 (e : Evidence) :
    review check_2e46446fe4ad_12 e = outcome check_2e46446fe4ad_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e46446fe4ad_12.context = .yes ∧ e.party check_2e46446fe4ad_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e46446fe4ad_12.action = .yes ∧ qualification check_2e46446fe4ad_12 e = .yes :=
  review_iff check_2e46446fe4ad_12 e
example : tests check_2e46446fe4ad_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二十六条（节选）　政务服务和数据管理部门应当依托公共数据平台健全电子证照库，归集有关部门核发的电子证照。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485ca466dd1f_26 : Rule :=
  ⟨"政务服务和数据管理部门", "政务服务和数据管理部门", "", "依托公共数据平台健全电子证照库，归集有关部门核发的电子证照", .duty⟩
theorem rule_485ca466dd1f_26 (e : Evidence) :
    review check_485ca466dd1f_26 e = outcome check_485ca466dd1f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_485ca466dd1f_26.context = .yes ∧ e.party check_485ca466dd1f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485ca466dd1f_26.action = .yes ∧ qualification check_485ca466dd1f_26 e = .yes :=
  review_iff check_485ca466dd1f_26 e
example : tests check_485ca466dd1f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第三十二条（节选）　市、县级人民政府应当加强城市绿地、公园建设，发挥城市绿地、公园的景观、生态、游憩、文化、防灾等功能，兼顾城市区域功能和生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a24f30ef88c4_32 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "加强城市绿地、公园建设，发挥城市绿地、公园的景观、生态、游憩、文化、防灾等功能，兼顾城市区域功能和生物多样性", .duty⟩
theorem rule_a24f30ef88c4_32 (e : Evidence) :
    review check_a24f30ef88c4_32 e = outcome check_a24f30ef88c4_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a24f30ef88c4_32.context = .yes ∧ e.party check_a24f30ef88c4_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a24f30ef88c4_32.action = .yes ∧ qualification check_a24f30ef88c4_32 e = .yes :=
  review_iff check_a24f30ef88c4_32 e
example : tests check_a24f30ef88c4_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第十八条（节选）　在森林防火区，因防治病虫鼠害、冻害、勘察、工程建设等特殊情况确需野外用火的，应当经县级人民政府批准，并按照要求采取防火措施，严防失火。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1635d5953e7_18 : Rule :=
  ⟨"在森林防火区，因防治病虫鼠害、冻害、勘察、工程建设等特殊情况确需野外用火的，", "本分句依上下文确定的适用主体", "", "经县级人民政府批准，并按照要求采取防火措施，严防失火", .duty⟩
theorem rule_d1635d5953e7_18 (e : Evidence) :
    review check_d1635d5953e7_18 e = outcome check_d1635d5953e7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1635d5953e7_18.context = .yes ∧ e.party check_d1635d5953e7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1635d5953e7_18.action = .yes ∧ qualification check_d1635d5953e7_18 e = .yes :=
  review_iff check_d1635d5953e7_18 e
example : tests check_d1635d5953e7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第四十一条（节选）　市、县级人民政府应当建立由文化和旅游行政主管部门牵头，公安、市场监督管理、应急管理、卫生健康、交通运输等部门参与的文化旅游市场和服务质量联合执法机制和信息反馈机制，制定联合执法监管责任清单，公布执法权限，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fb670b6773b9_41 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "建立由文化和旅游行政主管部门牵头，公安、市场监督管理、应急管理、卫生健康、交通运输等部门参与的文化旅游市场和服务质量联合执法机制和信息反馈机制，制定联合执法监管责任清单，公布执法权限，依法查处违法行为", .duty⟩
theorem rule_fb670b6773b9_41 (e : Evidence) :
    review check_fb670b6773b9_41 e = outcome check_fb670b6773b9_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb670b6773b9_41.context = .yes ∧ e.party check_fb670b6773b9_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb670b6773b9_41.action = .yes ∧ qualification check_fb670b6773b9_41 e = .yes :=
  review_iff check_fb670b6773b9_41 e
example : tests check_fb670b6773b9_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当设立投诉举报平台，受理不文明行为的投诉举报，并及时查处、反馈结果，为投诉人、举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91b5f1221b2f_33 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "设立投诉举报平台，受理不文明行为的投诉举报，并及时查处、反馈结果，为投诉人、举报人保密", .duty⟩
theorem rule_91b5f1221b2f_33 (e : Evidence) :
    review check_91b5f1221b2f_33 e = outcome check_91b5f1221b2f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_91b5f1221b2f_33.context = .yes ∧ e.party check_91b5f1221b2f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91b5f1221b2f_33.action = .yes ∧ qualification check_91b5f1221b2f_33 e = .yes :=
  review_iff check_91b5f1221b2f_33 e
example : tests check_91b5f1221b2f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第十三条（节选）　农业农村主管部门应当每年定期监测种植物、土壤中的重金属含量和农药残留量，监测农药、化肥等农用化学物质的使用量，并根据监测数据提出治理意见和措施，报同级人民政府同意后组织实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf13a5c89a4c_13 : Rule :=
  ⟨"农业农村主管部门", "农业农村主管部门", "", "每年定期监测种植物、土壤中的重金属含量和农药残留量，监测农药、化肥等农用化学物质的使用量，并根据监测数据提出治理意见和措施，报同级人民政府同意后组织实施", .duty⟩
theorem rule_bf13a5c89a4c_13 (e : Evidence) :
    review check_bf13a5c89a4c_13 e = outcome check_bf13a5c89a4c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf13a5c89a4c_13.context = .yes ∧ e.party check_bf13a5c89a4c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf13a5c89a4c_13.action = .yes ∧ qualification check_bf13a5c89a4c_13 e = .yes :=
  review_iff check_bf13a5c89a4c_13 e
example : tests check_bf13a5c89a4c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第十六条（节选）　市、县级人民政府应当对饮用水水源保护区内的公路、桥梁或者航道采取必要的防护措施，防止运输车辆和船舶发生事故污染饮用水水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf13a5c89a4c_16 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "对饮用水水源保护区内的公路、桥梁或者航道采取必要的防护措施，防止运输车辆和船舶发生事故污染饮用水水源", .duty⟩
theorem rule_bf13a5c89a4c_16 (e : Evidence) :
    review check_bf13a5c89a4c_16 e = outcome check_bf13a5c89a4c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf13a5c89a4c_16.context = .yes ∧ e.party check_bf13a5c89a4c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf13a5c89a4c_16.action = .yes ∧ qualification check_bf13a5c89a4c_16 e = .yes :=
  review_iff check_bf13a5c89a4c_16 e
example : tests check_bf13a5c89a4c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
