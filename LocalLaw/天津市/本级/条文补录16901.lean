import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第三十三条（节选）　鼓励在城市更新活动中以加强保障民生和激励公益贡献为导向核定容积率，根据国家有关规定，在依法依规制定相关规则时可以探索以下情形：（一）为保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施项目，以及老旧住宅成套化改造等城市更新项目，在对周边不产生负面影响的前提下，其新增建筑规模可以不受规划容积率指标的制约；（二）在规划条件之外，对多保留不可移动文物和历史风貌建筑、多无偿移交政府的公共服务设施等公益性贡献，其建筑面积可以按照贡献的相应建筑面积补足；
按共同前提逐项核对前两项归属
-/
def check_b8083ba54a43_33 : Rule :=
  ⟨"鼓励在城市更新活动中以加强保障民生和激励公益贡献为导向核定容积率，根据国家有关规定，在依法依规制定相关规则时可以探索以下情形", .member, "为保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施项目，以及老旧住宅成套化改造等城市更新项目，在对周边不产生负面影响的前提下，其新增建筑规模可以不受规划容积率指标的制约", "在规划条件之外，对多保留不可移动文物和历史风貌建筑、多无偿移交政府的公共服务设施等公益性贡献，其建筑面积可以按照贡献的相应建筑面积补足"⟩
theorem rule_b8083ba54a43_33 (e : Evidence) (i : Position) :
    review check_b8083ba54a43_33 e i = .listed ↔
    e.applies check_b8083ba54a43_33 i (words check_b8083ba54a43_33 i) = .yes ∧
    e.fact check_b8083ba54a43_33 i (words check_b8083ba54a43_33 i) = .yes :=
  positive_iff check_b8083ba54a43_33 e i
example : tests check_b8083ba54a43_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第四十六条（节选）　禁止从事下列危及城镇排水设施、污水处理设施、再生水利用设施安全的活动：（一）损毁、盗窃、穿凿、堵塞设施；（二）向设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
按共同前提逐项核对前两项归属
-/
def check_4973dc53ebc4_46 : Rule :=
  ⟨"禁止从事下列危及城镇排水设施、污水处理设施、再生水利用设施安全的活动", .member, "损毁、盗窃、穿凿、堵塞设施", "向设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣"⟩
theorem rule_4973dc53ebc4_46 (e : Evidence) (i : Position) :
    review check_4973dc53ebc4_46 e i = .listed ↔
    e.applies check_4973dc53ebc4_46 i (words check_4973dc53ebc4_46 i) = .yes ∧
    e.fact check_4973dc53ebc4_46 i (words check_4973dc53ebc4_46 i) = .yes :=
  positive_iff check_4973dc53ebc4_46 e i
example : tests check_4973dc53ebc4_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第二十条（节选）　出海人员不得有下列行为:(一)非法拦截、强行靠登、冲撞或者偷开他人船舶；(二)非法限制他人人身自由，扣押他人的船舶、船上物品或者其他财物；
按共同前提逐项核对前两项归属
-/
def check_93b9635b56c0_20 : Rule :=
  ⟨"出海人员不得有下列行为", .member, "非法拦截、强行靠登、冲撞或者偷开他人船舶", "非法限制他人人身自由，扣押他人的船舶、船上物品或者其他财物"⟩
theorem rule_93b9635b56c0_20 (e : Evidence) (i : Position) :
    review check_93b9635b56c0_20 e i = .listed ↔
    e.applies check_93b9635b56c0_20 i (words check_93b9635b56c0_20 i) = .yes ∧
    e.fact check_93b9635b56c0_20 i (words check_93b9635b56c0_20 i) = .yes :=
  positive_iff check_93b9635b56c0_20 e i
example : tests check_93b9635b56c0_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第二十二条（节选）　在管道线路中心线两侧和管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场周边，修建下列建筑物、构筑物的，建筑物、构筑物与管道线路和管道附属设施的距离应当符合国家技术规范的强制性要求：（一）居民小区、学校、医院、娱乐场所、车站、商场等人口密集的建筑物；（二）变电站、加油站、加气站、储油罐、储气罐等易燃易爆物品的生产、经营、存储场所。
按共同前提逐项核对前两项归属
-/
def check_90dd59f693af_22 : Rule :=
  ⟨"在管道线路中心线两侧和管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场周边，修建下列建筑物、构筑物的，建筑物、构筑物与管道线路和管道附属设施的距离应当符合国家技术规范的强制性要求", .member, "居民小区、学校、医院、娱乐场所、车站、商场等人口密集的建筑物", "变电站、加油站、加气站、储油罐、储气罐等易燃易爆物品的生产、经营、存储场所"⟩
theorem rule_90dd59f693af_22 (e : Evidence) (i : Position) :
    review check_90dd59f693af_22 e i = .listed ↔
    e.applies check_90dd59f693af_22 i (words check_90dd59f693af_22 i) = .yes ∧
    e.fact check_90dd59f693af_22 i (words check_90dd59f693af_22 i) = .yes :=
  positive_iff check_90dd59f693af_22 e i
example : tests check_90dd59f693af_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处或者其确定的有关基层组织、委托的戒毒专业服务组织应当与社区戒毒人员签订社区戒毒协议、社区康复协议，协议主要包括下列内容：（一）戒毒人员的基本情况及联系方式；（二）戒毒人员应当遵守的规定以及合法权益保障；
按共同前提逐项核对前两项归属
-/
def check_059695ed251c_36 : Rule :=
  ⟨"乡镇人民政府、街道办事处或者其确定的有关基层组织、委托的戒毒专业服务组织应当与社区戒毒人员签订社区戒毒协议、社区康复协议，协议主要包括下列内容", .member, "戒毒人员的基本情况及联系方式", "戒毒人员应当遵守的规定以及合法权益保障"⟩
theorem rule_059695ed251c_36 (e : Evidence) (i : Position) :
    review check_059695ed251c_36 e i = .listed ↔
    e.applies check_059695ed251c_36 i (words check_059695ed251c_36 i) = .yes ∧
    e.fact check_059695ed251c_36 i (words check_059695ed251c_36 i) = .yes :=
  positive_iff check_059695ed251c_36 e i
example : tests check_059695ed251c_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
