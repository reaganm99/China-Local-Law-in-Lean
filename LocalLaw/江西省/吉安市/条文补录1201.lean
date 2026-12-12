import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第十九条（节选）　户外广告出现外形污损、图文残缺、灯光显示不完整等影响市容的，户外广告设置者应当及时修复、更换或者拆除。
及时办理
-/
def check_8c7b31f3f7b5_19 : Rule := ⟨.time, "户外广告出现外形污损、图文残缺、灯光显示不完整等影响市容的，户外广告设置者", "及时", "修复、更换或者拆除"⟩
theorem rule_8c7b31f3f7b5_19 (e : Evidence) :
    review check_8c7b31f3f7b5_19 e = .complete ↔ fulfilled check_8c7b31f3f7b5_19 e :=
  complete_iff check_8c7b31f3f7b5_19 e
example : tests check_8c7b31f3f7b5_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第二十九条（节选）　市容和环境卫生主管部门、乡镇人民政府、街道办事处或者物业服务企业应当及时委托建筑垃圾清运服务单位运至指定的建筑垃圾消纳场所，
及时办理
-/
def check_8c7b31f3f7b5_29 : Rule := ⟨.time, "市容和环境卫生主管部门、乡镇人民政府、街道办事处或者物业服务企业", "及时", "委托建筑垃圾清运服务单位运至指定的建筑垃圾消纳场所"⟩
theorem rule_8c7b31f3f7b5_29 (e : Evidence) :
    review check_8c7b31f3f7b5_29 e = .complete ↔ fulfilled check_8c7b31f3f7b5_29 e :=
  complete_iff check_8c7b31f3f7b5_29 e
example : tests check_8c7b31f3f7b5_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第七条（节选）　接到举报的部门应当及时处理并对举报人的相关信息予以保密；
及时办理
-/
def check_eae65785ef36_7 : Rule := ⟨.time, "接到举报的部门", "及时", "处理并对举报人的相关信息予以保密"⟩
theorem rule_eae65785ef36_7 (e : Evidence) :
    review check_eae65785ef36_7 e = .complete ↔ fulfilled check_eae65785ef36_7 e :=
  complete_iff check_eae65785ef36_7 e
example : tests check_eae65785ef36_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第十一条（节选）　产生、收集、贮存、运输、利用、处置工业固体废物的单位和其他生产经营者，应当按照有关规定建立健全工业固体废物污染环境防治责任制度，
依指定依据办理
-/
def check_eae65785ef36_11 : Rule := ⟨.basis, "产生、收集、贮存、运输、利用、处置工业固体废物的单位和其他生产经营者，", "按照有关规定", "建立健全工业固体废物污染环境防治责任制度"⟩
theorem rule_eae65785ef36_11 (e : Evidence) :
    review check_eae65785ef36_11 e = .complete ↔ fulfilled check_eae65785ef36_11 e :=
  complete_iff check_eae65785ef36_11 e
example : tests check_eae65785ef36_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第二十二条（节选）　对属性不明、无法判定危害特性的工业固体废物，或者因原材料、生产工艺改变可能导致属性发生变化的工业固体废物，产生工业固体废物的单位和其他生产经营者应当按照国家有关规定开展危险废物鉴别。
依指定依据办理
-/
def check_eae65785ef36_22 : Rule := ⟨.basis, "对属性不明、无法判定危害特性的工业固体废物，或者因原材料、生产工艺改变可能导致属性发生变化的工业固体废物，产生工业固体废物的单位和其他生产经营者", "按照国家有关规定", "开展危险废物鉴别"⟩
theorem rule_eae65785ef36_22 (e : Evidence) :
    review check_eae65785ef36_22 e = .complete ↔ fulfilled check_eae65785ef36_22 e :=
  complete_iff check_eae65785ef36_22 e
example : tests check_eae65785ef36_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第六十二条（节选）　地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的部门应当及时对地方性法规进行检查，
及时办理
-/
def check_66c67b599b06_62 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的部门", "及时", "对地方性法规进行检查"⟩
theorem rule_66c67b599b06_62 (e : Evidence) :
    review check_66c67b599b06_62 e = .complete ↔ fulfilled check_66c67b599b06_62 e :=
  complete_iff check_66c67b599b06_62 e
example : tests check_66c67b599b06_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第十二条（节选）　安福武功山管委会应当会同有关主管部门对吉安武功山景区内的动植物资源、历史建筑、历史遗迹、地质遗迹和非物质文化遗产等进行调查、鉴定、登记，
会同办理
-/
def check_1c5f80e3536d_12 : Rule := ⟨.joint, "安福武功山管委会", "会同有关主管部门", "对吉安武功山景区内的动植物资源、历史建筑、历史遗迹、地质遗迹和非物质文化遗产等进行调查、鉴定、登记"⟩
theorem rule_1c5f80e3536d_12 (e : Evidence) :
    review check_1c5f80e3536d_12 e = .complete ↔ fulfilled check_1c5f80e3536d_12 e :=
  complete_iff check_1c5f80e3536d_12 e
example : tests check_1c5f80e3536d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第三十四条（节选）　在依法报有关主管部门审批前[，安福武功山管委会应当书面征求所跨行政区域所在地管委会的意见。
书面方式
-/
def check_1c5f80e3536d_34 : Rule := ⟨.written, "在依法报有关主管部门审批前[，安福武功山管委会", "书面", "征求所跨行政区域所在地管委会的意见"⟩
theorem rule_1c5f80e3536d_34 (e : Evidence) :
    review check_1c5f80e3536d_34 e = .complete ↔ fulfilled check_1c5f80e3536d_34 e :=
  complete_iff check_1c5f80e3536d_34 e
example : tests check_1c5f80e3536d_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
