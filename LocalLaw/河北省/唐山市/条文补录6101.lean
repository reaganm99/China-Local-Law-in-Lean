import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第六条（节选）　各级农经管理部门和乡（镇）人民政府负责对本行政区域内的农村集体资产管理工作进行统一指导和监督，其主要职责是：（一）贯彻执行集体资产管理的法律、法规和规章；（二）负责指导和帮助建立集体经济组织，健全和完善集体资产管理制度；
列举前两项归类核对
-/
def check_0ddfff664a6d_6 : Rule :=
  ⟨"各级农经管理部门和乡（镇）人民政府负责对本行政区域内的农村集体资产管理工作进行统一指导和监督，其主要职责是", .member, "贯彻执行集体资产管理的法律、法规和规章", "负责指导和帮助建立集体经济组织，健全和完善集体资产管理制度"⟩
theorem rule_0ddfff664a6d_6 (e : Evidence) (i : Position) :
    review check_0ddfff664a6d_6 e i = .listed ↔
    e.applies check_0ddfff664a6d_6 i (words check_0ddfff664a6d_6 i) = .yes ∧
    e.fact check_0ddfff664a6d_6 i (words check_0ddfff664a6d_6 i) = .yes :=
  positive_iff check_0ddfff664a6d_6 e i
example : tests check_0ddfff664a6d_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第七条（节选）　农村集体经济组织所有的资产包括：（一）法律规定属于集体所有的土地、山岭、荒地（含沙场）、水面和滩涂等自然资源；（二）农村集体经济组织兴建的建筑物、水利电力设施、采矿设施、乡村道路和教育、科技、文化、卫生、体育设施等；
列举前两项归类核对
-/
def check_0ddfff664a6d_7 : Rule :=
  ⟨"农村集体经济组织所有的资产包括", .member, "法律规定属于集体所有的土地、山岭、荒地（含沙场）、水面和滩涂等自然资源", "农村集体经济组织兴建的建筑物、水利电力设施、采矿设施、乡村道路和教育、科技、文化、卫生、体育设施等"⟩
theorem rule_0ddfff664a6d_7 (e : Evidence) (i : Position) :
    review check_0ddfff664a6d_7 e i = .listed ↔
    e.applies check_0ddfff664a6d_7 i (words check_0ddfff664a6d_7 i) = .yes ∧
    e.fact check_0ddfff664a6d_7 i (words check_0ddfff664a6d_7 i) = .yes :=
  positive_iff check_0ddfff664a6d_7 e i
example : tests check_0ddfff664a6d_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第三条（节选）　本条例所称地名包括：（一）市、县（市、区）、乡镇和街道行政区划名称；（二）村民委员会、居民委员会所在地名称，自然村名称；
列举前两项归类核对
-/
def check_314aa3062457_3 : Rule :=
  ⟨"本条例所称地名包括", .member, "市、县（市、区）、乡镇和街道行政区划名称", "村民委员会、居民委员会所在地名称，自然村名称"⟩
theorem rule_314aa3062457_3 (e : Evidence) (i : Position) :
    review check_314aa3062457_3 e i = .listed ↔
    e.applies check_314aa3062457_3 i (words check_314aa3062457_3 i) = .yes ∧
    e.fact check_314aa3062457_3 i (words check_314aa3062457_3 i) = .yes :=
  positive_iff check_314aa3062457_3 e i
example : tests check_314aa3062457_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第六条（节选）　市、县级人民政府城市市容和环境卫生主管部门的主要职责是：（一）贯彻执行城市市容和环境卫生管理法规，具体组织和领导城市市容和环境卫生管理队伍，行使管理职能；（二）组织编制城市市容和环境卫生发展规划以及环境卫生、户外广告、城市景观照明等专项规划，组织编制城市市容和环境卫生年度计划，参与城市环境卫生设施规划设计方案的审查和环境卫生设施的竣工验收；
列举前两项归类核对
-/
def check_2c9bd2872cb0_6 : Rule :=
  ⟨"市、县级人民政府城市市容和环境卫生主管部门的主要职责是", .member, "贯彻执行城市市容和环境卫生管理法规，具体组织和领导城市市容和环境卫生管理队伍，行使管理职能", "组织编制城市市容和环境卫生发展规划以及环境卫生、户外广告、城市景观照明等专项规划，组织编制城市市容和环境卫生年度计划，参与城市环境卫生设施规划设计方案的审查和环境卫生设施的竣工验收"⟩
theorem rule_2c9bd2872cb0_6 (e : Evidence) (i : Position) :
    review check_2c9bd2872cb0_6 e i = .listed ↔
    e.applies check_2c9bd2872cb0_6 i (words check_2c9bd2872cb0_6 i) = .yes ∧
    e.fact check_2c9bd2872cb0_6 i (words check_2c9bd2872cb0_6 i) = .yes :=
  positive_iff check_2c9bd2872cb0_6 e i
example : tests check_2c9bd2872cb0_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第七条（节选）　房地产转让包括：（一）买卖；（二）赠与；
列举前两项归类核对
-/
def check_988c0010ec3c_7 : Rule :=
  ⟨"房地产转让包括", .member, "买卖", "赠与"⟩
theorem rule_988c0010ec3c_7 (e : Evidence) (i : Position) :
    review check_988c0010ec3c_7 e i = .listed ↔
    e.applies check_988c0010ec3c_7 i (words check_988c0010ec3c_7 i) = .yes ∧
    e.fact check_988c0010ec3c_7 i (words check_988c0010ec3c_7 i) = .yes :=
  positive_iff check_988c0010ec3c_7 e i
example : tests check_988c0010ec3c_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第五条（节选）　水利工程管理单位主要职责是：（一）宣传和执行有关法律、法规和本办法；（二）按照水利工程管理规范要求，做好水利工程及其附属设施的检查、观测和养护维修工作，确保水利工程完好；
列举前两项归类核对
-/
def check_1e9999bb8be1_5 : Rule :=
  ⟨"水利工程管理单位主要职责是", .member, "宣传和执行有关法律、法规和本办法", "按照水利工程管理规范要求，做好水利工程及其附属设施的检查、观测和养护维修工作，确保水利工程完好"⟩
theorem rule_1e9999bb8be1_5 (e : Evidence) (i : Position) :
    review check_1e9999bb8be1_5 e i = .listed ↔
    e.applies check_1e9999bb8be1_5 i (words check_1e9999bb8be1_5 i) = .yes ∧
    e.fact check_1e9999bb8be1_5 i (words check_1e9999bb8be1_5 i) = .yes :=
  positive_iff check_1e9999bb8be1_5 e i
example : tests check_1e9999bb8be1_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第七条（节选）　城市社区的居民委员会和实行物业管理的农村社区村民委员会具体履行下列职责：（一）协助和配合街道办事处、乡镇人民政府做好第一款规定的相关工作；（二）派员参加业主大会和业主委员会会议，了解物业管理工作情况；
列举前两项归类核对
-/
def check_25c00395baee_7 : Rule :=
  ⟨"城市社区的居民委员会和实行物业管理的农村社区村民委员会具体履行下列职责", .member, "协助和配合街道办事处、乡镇人民政府做好第一款规定的相关工作", "派员参加业主大会和业主委员会会议，了解物业管理工作情况"⟩
theorem rule_25c00395baee_7 (e : Evidence) (i : Position) :
    review check_25c00395baee_7 e i = .listed ↔
    e.applies check_25c00395baee_7 i (words check_25c00395baee_7 i) = .yes ∧
    e.fact check_25c00395baee_7 i (words check_25c00395baee_7 i) = .yes :=
  positive_iff check_25c00395baee_7 e i
example : tests check_25c00395baee_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第二十条（节选）　自然人、法人和非法人组织的良好信息包括下列内容：（一）国家机关、法律法规授权具有管理公共事务职能的组织等授予的表彰奖励等信息；（二）志愿服务、慈善捐赠、见义勇为等信息；
列举前两项归类核对
-/
def check_a34b40b41280_20 : Rule :=
  ⟨"自然人、法人和非法人组织的良好信息包括下列内容", .member, "国家机关、法律法规授权具有管理公共事务职能的组织等授予的表彰奖励等信息", "志愿服务、慈善捐赠、见义勇为等信息"⟩
theorem rule_a34b40b41280_20 (e : Evidence) (i : Position) :
    review check_a34b40b41280_20 e i = .listed ↔
    e.applies check_a34b40b41280_20 i (words check_a34b40b41280_20 i) = .yes ∧
    e.fact check_a34b40b41280_20 i (words check_a34b40b41280_20 i) = .yes :=
  positive_iff check_a34b40b41280_20 e i
example : tests check_a34b40b41280_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第二十二条（节选）　自然人、法人和非法人组织的其他信息包括下列内容：（一）信用承诺以及履行承诺信息；（二）监督检查、抽查、约谈等信用监管信息；
列举前两项归类核对
-/
def check_a34b40b41280_22 : Rule :=
  ⟨"自然人、法人和非法人组织的其他信息包括下列内容", .member, "信用承诺以及履行承诺信息", "监督检查、抽查、约谈等信用监管信息"⟩
theorem rule_a34b40b41280_22 (e : Evidence) (i : Position) :
    review check_a34b40b41280_22 e i = .listed ↔
    e.applies check_a34b40b41280_22 i (words check_a34b40b41280_22 i) = .yes ∧
    e.fact check_a34b40b41280_22 i (words check_a34b40b41280_22 i) = .yes :=
  positive_iff check_a34b40b41280_22 e i
example : tests check_a34b40b41280_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十四条（节选）　地震应急预案的内容应当包括：（一）组织指挥体系及其职责；（二）预防和预警运行机制；
列举前两项分别核对
-/
def check_514c960d3cd1_34 : Rule :=
  ⟨"地震应急预案的内容应当包括", .must, "组织指挥体系及其职责", "预防和预警运行机制"⟩
theorem rule_514c960d3cd1_34 (e : Evidence) (i : Position) :
    review check_514c960d3cd1_34 e i = .fulfilled ↔
    e.applies check_514c960d3cd1_34 i (words check_514c960d3cd1_34 i) = .yes ∧
    e.fact check_514c960d3cd1_34 i (words check_514c960d3cd1_34 i) = .yes :=
  positive_iff check_514c960d3cd1_34 e i
example : tests check_514c960d3cd1_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
