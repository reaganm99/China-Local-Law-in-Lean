import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第三条（节选）　专业技术人员继续教育，是指对专业技术人员进行专业知识和技能补充、增新和提高的教育。
术语与末尾属类同一对象核对
-/
def check_2a212e78adea_3 : Rule :=
  ⟨"专业技术人员继续教育", "对专业技术人员进行专业知识和技能补充、增新和提高", "教育", none⟩
theorem rule_2a212e78adea_3 (e : Evidence) :
    positive (review check_2a212e78adea_3 e) ↔ confirmed check_2a212e78adea_3 e :=
  positive_iff check_2a212e78adea_3 e
example : tests check_2a212e78adea_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第二条（节选）　本条例所称代表议案，是指十名以上代表联名，依照法定程序向市人民代表大会提出的属于市人民代表大会职权范围内的议事原案。
术语与末尾属类同一对象核对
-/
def check_7041f0cb600a_2 : Rule :=
  ⟨"代表议案", "十名以上代表联名，依照法定程序向市人民代表大会提出的属于市人民代表大会职权范围内", "议事原案", none⟩
theorem rule_7041f0cb600a_2 (e : Evidence) :
    positive (review check_7041f0cb600a_2 e) ↔ confirmed check_7041f0cb600a_2 e :=
  positive_iff check_7041f0cb600a_2 e
example : tests check_7041f0cb600a_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第四十五条（节选）　（二）快速船，是指静水时速为三十五公里以上的船舶；
分项释义同一对象核对
-/
def check_633b3e8c3d07_45 : Rule :=
  ⟨"快速船", "静水时速为三十五公里以上", "船舶", none⟩
theorem rule_633b3e8c3d07_45 (e : Evidence) :
    positive (review check_633b3e8c3d07_45 e) ↔ confirmed check_633b3e8c3d07_45 e :=
  positive_iff check_633b3e8c3d07_45 e
example : tests check_633b3e8c3d07_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第三十八条（节选）　（四）地名标志，是指标示地理实体标准地名及相关信息的设施；
分项释义同一对象核对
-/
def check_6990b51241d3_38 : Rule :=
  ⟨"地名标志", "标示地理实体标准地名及相关信息", "设施", none⟩
theorem rule_6990b51241d3_38 (e : Evidence) :
    positive (review check_6990b51241d3_38 e) ↔ confirmed check_6990b51241d3_38 e :=
  positive_iff check_6990b51241d3_38 e
example : tests check_6990b51241d3_38 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第四十四条（节选）　（一）巡游出租汽车，是指喷涂安装巡游出租汽车标识，以在道路上巡游揽客、站点候客等方式揽客，以符合条件的车辆和驾驶员为乘客提供运输服务，按照乘客意愿行驶，根据行驶里程和时间计费的方式经营的客运出租汽车。
分项释义同一对象核对
-/
def check_b777bb285ffe_44 : Rule :=
  ⟨"巡游出租汽车", "喷涂安装巡游出租汽车标识，以在道路上巡游揽客、站点候客等方式揽客，以符合条件的车辆和驾驶员为乘客提供运输服务，按照乘客意愿行驶，根据行驶里程和时间计费的方式经营", "客运出租汽车", none⟩
theorem rule_b777bb285ffe_44 (e : Evidence) :
    positive (review check_b777bb285ffe_44 e) ↔ confirmed check_b777bb285ffe_44 e :=
  positive_iff check_b777bb285ffe_44 e
example : tests check_b777bb285ffe_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第四十七条（节选）　（一）建筑幕墙，是指由玻璃、石材等面板与支承结构体系组成的，相对于主体结构有一定位移能力或者自身有一定变形能力，不承担主体结构所受作用的建筑外围护墙。
分项释义同一对象核对
-/
def check_5d58f81c4c83_47 : Rule :=
  ⟨"建筑幕墙", "由玻璃、石材等面板与支承结构体系组成的，相对于主体结构有一定位移能力或者自身有一定变形能力，不承担主体结构所受作用", "建筑外围护墙", none⟩
theorem rule_5d58f81c4c83_47 (e : Evidence) :
    positive (review check_5d58f81c4c83_47 e) ↔ confirmed check_5d58f81c4c83_47 e :=
  positive_iff check_5d58f81c4c83_47 e
example : tests check_5d58f81c4c83_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三条（节选）　（一）数据，是指任何以电子或者其他方式对信息的记录，包括公共数据、企业数据和个人数据等；
释义及其明列示例核对
-/
def check_d4fabcc0b2f3_3 : Rule :=
  ⟨"数据", "任何以电子或者其他方式对信息", "记录", some "公共数据、企业数据和个人数据等"⟩
theorem rule_d4fabcc0b2f3_3 (e : Evidence) :
    positive (review check_d4fabcc0b2f3_3 e) ↔ confirmed check_d4fabcc0b2f3_3 e :=
  positive_iff check_d4fabcc0b2f3_3 e
example : tests check_d4fabcc0b2f3_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三条（节选）　本条例所称车联网，是指以车内、车与车、车与路、车与人、车与服务平台的全方位网络连接为基础，按照约定的通信协议和数据交互标准进行无线通信和信息交换的信息物理系统。
术语与末尾属类同一对象核对
-/
def check_e722230d3549_3 : Rule :=
  ⟨"车联网", "以车内、车与车、车与路、车与人、车与服务平台的全方位网络连接为基础，按照约定的通信协议和数据交互标准进行无线通信和信息交换", "信息物理系统", none⟩
theorem rule_e722230d3549_3 (e : Evidence) :
    positive (review check_e722230d3549_3 e) ↔ confirmed check_e722230d3549_3 e :=
  positive_iff check_e722230d3549_3 e
example : tests check_e722230d3549_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
