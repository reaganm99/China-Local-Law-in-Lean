import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第五条（节选）　市、县（市）区人民政府科技行政管理部门负责组织本行政区域内企业科技进步发展规划的实施和企业科技进步的管理、指导和服务工作。
直接负责事项
-/
def check_e5b6c16f48c5_5 : Rule := ⟨.direct, "市、县（市）区人民政府科技行政管理部门", "组织本行政区域内企业科技进步发展规划的实施和企业科技进步的管理、指导和服务工作"⟩
theorem rule_e5b6c16f48c5_5 (x : Record) :
    assess check_e5b6c16f48c5_5 x = .missing ↔
      x.inScope check_e5b6c16f48c5_5.office check_e5b6c16f48c5_5.matter = .yes ∧
      allocation check_e5b6c16f48c5_5 x = .yes ∧ x.performed check_e5b6c16f48c5_5.office check_e5b6c16f48c5_5.matter = .no :=
  missing_iff _ _
example : tests check_e5b6c16f48c5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第五条（节选）　市、县级人民政府旅游主管部门负责本行政区域内全域旅游的发展与监督管理工作。
直接负责事项
-/
def check_7d91180beef9_5 : Rule := ⟨.direct, "市、县级人民政府旅游主管部门", "本行政区域内全域旅游的发展与监督管理工作"⟩
theorem rule_7d91180beef9_5 (x : Record) :
    assess check_7d91180beef9_5 x = .missing ↔
      x.inScope check_7d91180beef9_5.office check_7d91180beef9_5.matter = .yes ∧
      allocation check_7d91180beef9_5 x = .yes ∧ x.performed check_7d91180beef9_5.office check_7d91180beef9_5.matter = .no :=
  missing_iff _ _
example : tests check_7d91180beef9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三十一条（节选）　市、县级人民政府旅游主管部门负责组织和协调本区域大型旅游活动以及旅游整体形象的宣传、推广；
直接负责事项
-/
def check_7d91180beef9_31 : Rule := ⟨.direct, "市、县级人民政府旅游主管部门", "组织和协调本区域大型旅游活动以及旅游整体形象的宣传、推广"⟩
theorem rule_7d91180beef9_31 (x : Record) :
    assess check_7d91180beef9_31 x = .missing ↔
      x.inScope check_7d91180beef9_31.office check_7d91180beef9_31.matter = .yes ∧
      allocation check_7d91180beef9_31 x = .yes ∧ x.performed check_7d91180beef9_31.office check_7d91180beef9_31.matter = .no :=
  missing_iff _ _
example : tests check_7d91180beef9_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第五条（节选）　其他有关部门按照各自职责，配合体育行政部门做好全民健身工作。
职责分工事项
-/
def check_3a09da08384f_5 : Rule := ⟨.allocated, "其他有关部门", "配合体育行政部门做好全民健身工作"⟩
theorem rule_3a09da08384f_5 (x : Record) :
    assess check_3a09da08384f_5 x = .missing ↔
      x.inScope check_3a09da08384f_5.office check_3a09da08384f_5.matter = .yes ∧
      allocation check_3a09da08384f_5 x = .yes ∧ x.performed check_3a09da08384f_5.office check_3a09da08384f_5.matter = .no :=
  missing_iff _ _
example : tests check_3a09da08384f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三条（节选）　市人民政府城乡规划主管部门负责本市行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_67ab0d795a1d_3 : Rule := ⟨.direct, "市人民政府城乡规划主管部门", "本市行政区域内的城乡规划管理工作"⟩
theorem rule_67ab0d795a1d_3 (x : Record) :
    assess check_67ab0d795a1d_3 x = .missing ↔
      x.inScope check_67ab0d795a1d_3.office check_67ab0d795a1d_3.matter = .yes ∧
      allocation check_67ab0d795a1d_3 x = .yes ∧ x.performed check_67ab0d795a1d_3.office check_67ab0d795a1d_3.matter = .no :=
  missing_iff _ _
example : tests check_67ab0d795a1d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第五条（节选）　市、县级人民政府城市供水主管部门负责本行政区域内城市供水用水监督管理工作。
直接负责事项
-/
def check_8f7c494d0a49_5 : Rule := ⟨.direct, "市、县级人民政府城市供水主管部门", "本行政区域内城市供水用水监督管理工作"⟩
theorem rule_8f7c494d0a49_5 (x : Record) :
    assess check_8f7c494d0a49_5 x = .missing ↔
      x.inScope check_8f7c494d0a49_5.office check_8f7c494d0a49_5.matter = .yes ∧
      allocation check_8f7c494d0a49_5 x = .yes ∧ x.performed check_8f7c494d0a49_5.office check_8f7c494d0a49_5.matter = .no :=
  missing_iff _ _
example : tests check_8f7c494d0a49_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第五条（节选）　县级人民政府城市市容和环境卫生主管部门负责本辖区内城市市容和环境卫生管理工作。
直接负责事项
-/
def check_2c9bd2872cb0_5 : Rule := ⟨.direct, "县级人民政府城市市容和环境卫生主管部门", "本辖区内城市市容和环境卫生管理工作"⟩
theorem rule_2c9bd2872cb0_5 (x : Record) :
    assess check_2c9bd2872cb0_5 x = .missing ↔
      x.inScope check_2c9bd2872cb0_5.office check_2c9bd2872cb0_5.matter = .yes ∧
      allocation check_2c9bd2872cb0_5 x = .yes ∧ x.performed check_2c9bd2872cb0_5.office check_2c9bd2872cb0_5.matter = .no :=
  missing_iff _ _
example : tests check_2c9bd2872cb0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第三条（节选）　市、县级人民政府城市绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_5a6112abb562_3 : Rule := ⟨.direct, "市、县级人民政府城市绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_5a6112abb562_3 (x : Record) :
    assess check_5a6112abb562_3 x = .missing ↔
      x.inScope check_5a6112abb562_3.office check_5a6112abb562_3.matter = .yes ∧
      allocation check_5a6112abb562_3 x = .yes ∧ x.performed check_5a6112abb562_3.office check_5a6112abb562_3.matter = .no :=
  missing_iff _ _
example : tests check_5a6112abb562_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第五条（节选）　市、县级人民政府负责组织、协调有关部门和单位做好本行政区域内的工业遗产保护与利用工作。
直接负责事项
-/
def check_ea45c1d5c9d0_5 : Rule := ⟨.direct, "市、县级人民政府", "组织、协调有关部门和单位做好本行政区域内的工业遗产保护与利用工作"⟩
theorem rule_ea45c1d5c9d0_5 (x : Record) :
    assess check_ea45c1d5c9d0_5 x = .missing ↔
      x.inScope check_ea45c1d5c9d0_5.office check_ea45c1d5c9d0_5.matter = .yes ∧
      allocation check_ea45c1d5c9d0_5 x = .yes ∧ x.performed check_ea45c1d5c9d0_5.office check_ea45c1d5c9d0_5.matter = .no :=
  missing_iff _ _
example : tests check_ea45c1d5c9d0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第十条（节选）　县级人民政府工业和信息化主管部门负责实施本行政区域内工业遗产调查和推荐申报工作。
直接负责事项
-/
def check_ea45c1d5c9d0_10 : Rule := ⟨.direct, "县级人民政府工业和信息化主管部门", "实施本行政区域内工业遗产调查和推荐申报工作"⟩
theorem rule_ea45c1d5c9d0_10 (x : Record) :
    assess check_ea45c1d5c9d0_10 x = .missing ↔
      x.inScope check_ea45c1d5c9d0_10.office check_ea45c1d5c9d0_10.matter = .yes ∧
      allocation check_ea45c1d5c9d0_10 x = .yes ∧ x.performed check_ea45c1d5c9d0_10.office check_ea45c1d5c9d0_10.matter = .no :=
  missing_iff _ _
example : tests check_ea45c1d5c9d0_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第三条（节选）　其他县（市、区）人民政府房地产主管部门负责本行政区域内的房地产交易管理服务工作。
直接负责事项
-/
def check_988c0010ec3c_3 : Rule := ⟨.direct, "其他县（市、区）人民政府房地产主管部门", "本行政区域内的房地产交易管理服务工作"⟩
theorem rule_988c0010ec3c_3 (x : Record) :
    assess check_988c0010ec3c_3 x = .missing ↔
      x.inScope check_988c0010ec3c_3.office check_988c0010ec3c_3.matter = .yes ∧
      allocation check_988c0010ec3c_3 x = .yes ∧ x.performed check_988c0010ec3c_3.office check_988c0010ec3c_3.matter = .no :=
  missing_iff _ _
example : tests check_988c0010ec3c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第三条（节选）　市、县（市）区文化行政管理部门负责本行政区域内文物的保护管理工作。
直接负责事项
-/
def check_c63d367dcba8_3 : Rule := ⟨.direct, "市、县（市）区文化行政管理部门", "本行政区域内文物的保护管理工作"⟩
theorem rule_c63d367dcba8_3 (x : Record) :
    assess check_c63d367dcba8_3 x = .missing ↔
      x.inScope check_c63d367dcba8_3.office check_c63d367dcba8_3.matter = .yes ∧
      allocation check_c63d367dcba8_3 x = .yes ∧ x.performed check_c63d367dcba8_3.office check_c63d367dcba8_3.matter = .no :=
  missing_iff _ _
example : tests check_c63d367dcba8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第三条（节选）　市人民政府水行政主管部门负责全市水利工程的统一管理工作。
直接负责事项
-/
def check_1e9999bb8be1_3 : Rule := ⟨.direct, "市人民政府水行政主管部门", "全市水利工程的统一管理工作"⟩
theorem rule_1e9999bb8be1_3 (x : Record) :
    assess check_1e9999bb8be1_3 x = .missing ↔
      x.inScope check_1e9999bb8be1_3.office check_1e9999bb8be1_3.matter = .yes ∧
      allocation check_1e9999bb8be1_3 x = .yes ∧ x.performed check_1e9999bb8be1_3.office check_1e9999bb8be1_3.matter = .no :=
  missing_iff _ _
example : tests check_1e9999bb8be1_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第四条（节选）　发展和改革、公安、财政、自然资源和规划、住房和城乡建设、交通运输、生态环境、应急管理、农业农村等有关部门以及海事、海关等有关机构按照各自职责，负责港口的相关管理工作。
职责分工事项
-/
def check_931d96bd138a_4 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源和规划、住房和城乡建设、交通运输、生态环境、应急管理、农业农村等有关部门以及海事、海关等有关机构", "负责港口的相关管理工作"⟩
theorem rule_931d96bd138a_4 (x : Record) :
    assess check_931d96bd138a_4 x = .missing ↔
      x.inScope check_931d96bd138a_4.office check_931d96bd138a_4.matter = .yes ∧
      allocation check_931d96bd138a_4 x = .yes ∧ x.performed check_931d96bd138a_4.office check_931d96bd138a_4.matter = .no :=
  missing_iff _ _
example : tests check_931d96bd138a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第五条（节选）　市、县级住房城乡建设主管部门负责物业管理活动的指导和监督管理工作。
直接负责事项
-/
def check_25c00395baee_5 : Rule := ⟨.direct, "市、县级住房城乡建设主管部门", "物业管理活动的指导和监督管理工作"⟩
theorem rule_25c00395baee_5 (x : Record) :
    assess check_25c00395baee_5 x = .missing ↔
      x.inScope check_25c00395baee_5.office check_25c00395baee_5.matter = .yes ∧
      allocation check_25c00395baee_5 x = .yes ∧ x.performed check_25c00395baee_5.office check_25c00395baee_5.matter = .no :=
  missing_iff _ _
example : tests check_25c00395baee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第四条（节选）　市、县两级人民政府卫生行政主管部门负责献血、采供血和临床用血的监督管理工作。
直接负责事项
-/
def check_effd397e1e1c_4 : Rule := ⟨.direct, "市、县两级人民政府卫生行政主管部门", "献血、采供血和临床用血的监督管理工作"⟩
theorem rule_effd397e1e1c_4 (x : Record) :
    assess check_effd397e1e1c_4 x = .missing ↔
      x.inScope check_effd397e1e1c_4.office check_effd397e1e1c_4.matter = .yes ∧
      allocation check_effd397e1e1c_4 x = .yes ∧ x.performed check_effd397e1e1c_4.office check_effd397e1e1c_4.matter = .no :=
  missing_iff _ _
example : tests check_effd397e1e1c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第五条（节选）　各级人民政府的财政、物价、人事、劳动与社会保障、统计、城建、公安、交通等有关部门按照各自的职责，互相配合共同做好献血工作。
职责分工事项
-/
def check_effd397e1e1c_5 : Rule := ⟨.allocated, "各级人民政府的财政、物价、人事、劳动与社会保障、统计、城建、公安、交通等有关部门", "互相配合共同做好献血工作"⟩
theorem rule_effd397e1e1c_5 (x : Record) :
    assess check_effd397e1e1c_5 x = .missing ↔
      x.inScope check_effd397e1e1c_5.office check_effd397e1e1c_5.matter = .yes ∧
      allocation check_effd397e1e1c_5 x = .yes ∧ x.performed check_effd397e1e1c_5.office check_effd397e1e1c_5.matter = .no :=
  missing_iff _ _
example : tests check_effd397e1e1c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第三条（节选）　市邮政管理部门负责本市邮政普遍服务和邮政市场的监督管理工作。
直接负责事项
-/
def check_6489091798a8_3 : Rule := ⟨.direct, "市邮政管理部门", "本市邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_6489091798a8_3 (x : Record) :
    assess check_6489091798a8_3 x = .missing ↔
      x.inScope check_6489091798a8_3.office check_6489091798a8_3.matter = .yes ∧
      allocation check_6489091798a8_3 x = .yes ∧ x.performed check_6489091798a8_3.office check_6489091798a8_3.matter = .no :=
  missing_iff _ _
example : tests check_6489091798a8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第六条（节选）　公安、消防、交通运输、海事、卫生健康、发展和改革、工业和信息化、住房和城乡建设、人防、生态环境、无线电管理、民政等部门按照各自职责做好应急处置、抢险救援、秩序维护、灾害救助、恢复重建等相关工作。
职责分工事项
-/
def check_bd806be771ec_6 : Rule := ⟨.allocated, "公安、消防、交通运输、海事、卫生健康、发展和改革、工业和信息化、住房和城乡建设、人防、生态环境、无线电管理、民政等部门", "做好应急处置、抢险救援、秩序维护、灾害救助、恢复重建等相关工作"⟩
theorem rule_bd806be771ec_6 (x : Record) :
    assess check_bd806be771ec_6 x = .missing ↔
      x.inScope check_bd806be771ec_6.office check_bd806be771ec_6.matter = .yes ∧
      allocation check_bd806be771ec_6 x = .yes ∧ x.performed check_bd806be771ec_6.office check_bd806be771ec_6.matter = .no :=
  missing_iff _ _
example : tests check_bd806be771ec_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第六条（节选）　市、县（市、区）人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作。
直接负责事项
-/
def check_514c960d3cd1_6 : Rule := ⟨.direct, "市、县（市、区）人民政府抗震救灾指挥机构", "统一领导、指挥和协调本行政区域的抗震救灾工作"⟩
theorem rule_514c960d3cd1_6 (x : Record) :
    assess check_514c960d3cd1_6 x = .missing ↔
      x.inScope check_514c960d3cd1_6.office check_514c960d3cd1_6.matter = .yes ∧
      allocation check_514c960d3cd1_6 x = .yes ∧ x.performed check_514c960d3cd1_6.office check_514c960d3cd1_6.matter = .no :=
  missing_iff _ _
example : tests check_514c960d3cd1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第二十二条（节选）　县（市、区）地震工作主管部门负责地震安全性评价现场监督。
直接负责事项
-/
def check_514c960d3cd1_22 : Rule := ⟨.direct, "县（市、区）地震工作主管部门", "地震安全性评价现场监督"⟩
theorem rule_514c960d3cd1_22 (x : Record) :
    assess check_514c960d3cd1_22 x = .missing ↔
      x.inScope check_514c960d3cd1_22.office check_514c960d3cd1_22.matter = .yes ∧
      allocation check_514c960d3cd1_22 x = .yes ∧ x.performed check_514c960d3cd1_22.office check_514c960d3cd1_22.matter = .no :=
  missing_iff _ _
example : tests check_514c960d3cd1_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第五条（节选）　水库管理机构负责水库库区的日常管理工作。
直接负责事项
-/
def check_481b91635ff2_5 : Rule := ⟨.direct, "水库管理机构", "水库库区的日常管理工作"⟩
theorem rule_481b91635ff2_5 (x : Record) :
    assess check_481b91635ff2_5 x = .missing ↔
      x.inScope check_481b91635ff2_5.office check_481b91635ff2_5.matter = .yes ∧
      allocation check_481b91635ff2_5 x = .yes ∧ x.performed check_481b91635ff2_5.office check_481b91635ff2_5.matter = .no :=
  missing_iff _ _
example : tests check_481b91635ff2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第七条（节选）　唐山清东陵保护区管理委员会负责清东陵保护的监督管理工作。
直接负责事项
-/
def check_6b15441ca0f6_7 : Rule := ⟨.direct, "唐山清东陵保护区管理委员会", "清东陵保护的监督管理工作"⟩
theorem rule_6b15441ca0f6_7 (x : Record) :
    assess check_6b15441ca0f6_7 x = .missing ↔
      x.inScope check_6b15441ca0f6_7.office check_6b15441ca0f6_7.matter = .yes ∧
      allocation check_6b15441ca0f6_7 x = .yes ∧ x.performed check_6b15441ca0f6_7.office check_6b15441ca0f6_7.matter = .no :=
  missing_iff _ _
example : tests check_6b15441ca0f6_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
