import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第二十五条（节选）　鼓励传统村落所在地村民委员会将传统村落保护事项纳入村规民约。
鼓励事项
-/
def check_820066c043cf_25 : Rule := ⟨.encourage, "", none, "传统村落所在地村民委员会将传统村落保护事项纳入村规民约"⟩
theorem rule_820066c043cf_25 (e : Evidence) (c : Claim) :
    review check_820066c043cf_25 e c = .matchesText ↔ applies check_820066c043cf_25 e c :=
  matches_iff check_820066c043cf_25 e c
example : tests check_820066c043cf_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十条（节选）　鼓励和支持乡村传统建筑工匠开展技艺传承活动。
鼓励与支持事项
-/
def check_820066c043cf_30 : Rule := ⟨.both, "", none, "乡村传统建筑工匠开展技艺传承活动"⟩
theorem rule_820066c043cf_30 (e : Evidence) (c : Claim) :
    review check_820066c043cf_30 e c = .matchesText ↔ applies check_820066c043cf_30 e c :=
  matches_iff check_820066c043cf_30 e c
example : tests check_820066c043cf_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十二条（节选）　鼓励村民在传统村落内从事传统特色产业的生产、加工、销售等活动。
鼓励事项
-/
def check_820066c043cf_32 : Rule := ⟨.encourage, "", none, "村民在传统村落内从事传统特色产业的生产、加工、销售等活动"⟩
theorem rule_820066c043cf_32 (e : Evidence) (c : Claim) :
    review check_820066c043cf_32 e c = .matchesText ↔ applies check_820066c043cf_32 e c :=
  matches_iff check_820066c043cf_32 e c
example : tests check_820066c043cf_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第七条（节选）　鼓励开展维护停车秩序的志愿服务。
鼓励事项
-/
def check_b1f0c753829c_7 : Rule := ⟨.encourage, "", none, "开展维护停车秩序的志愿服务"⟩
theorem rule_b1f0c753829c_7 (e : Evidence) (c : Claim) :
    review check_b1f0c753829c_7 e c = .matchesText ↔ applies check_b1f0c753829c_7 e c :=
  matches_iff check_b1f0c753829c_7 e c
example : tests check_b1f0c753829c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第十三条（节选）　鼓励利用待建土地、空闲厂区、边角空地、桥下空间等闲置场所依法设置临时停车设施。
鼓励事项
-/
def check_b1f0c753829c_13 : Rule := ⟨.encourage, "", none, "利用待建土地、空闲厂区、边角空地、桥下空间等闲置场所依法设置临时停车设施"⟩
theorem rule_b1f0c753829c_13 (e : Evidence) (c : Claim) :
    review check_b1f0c753829c_13 e c = .matchesText ↔ applies check_b1f0c753829c_13 e c :=
  matches_iff check_b1f0c753829c_13 e c
example : tests check_b1f0c753829c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第十九条（节选）　鼓励社会资本投资建设停车场。
鼓励事项
-/
def check_b1f0c753829c_19 : Rule := ⟨.encourage, "", none, "社会资本投资建设停车场"⟩
theorem rule_b1f0c753829c_19 (e : Evidence) (c : Claim) :
    review check_b1f0c753829c_19 e c = .matchesText ↔ applies check_b1f0c753829c_19 e c :=
  matches_iff check_b1f0c753829c_19 e c
example : tests check_b1f0c753829c_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文节选
第二十条（节选）　鼓励危险废物无害化综合利用。
鼓励事项
-/
def check_95c2a9fe0e96_20 : Rule := ⟨.encourage, "", none, "危险废物无害化综合利用"⟩
theorem rule_95c2a9fe0e96_20 (e : Evidence) (c : Claim) :
    review check_95c2a9fe0e96_20 e c = .matchesText ↔ applies check_95c2a9fe0e96_20 e c :=
  matches_iff check_95c2a9fe0e96_20 e c
example : tests check_95c2a9fe0e96_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四十八条（节选）　鼓励和支持公民、法人和其他组织依法开展有利于促进城市国际化的交流合作。
鼓励与支持事项
-/
def check_7ab13944d29f_48 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法开展有利于促进城市国际化的交流合作"⟩
theorem rule_7ab13944d29f_48 (e : Evidence) (c : Claim) :
    review check_7ab13944d29f_48 e c = .matchesText ↔ applies check_7ab13944d29f_48 e c :=
  matches_iff check_7ab13944d29f_48 e c
example : tests check_7ab13944d29f_48 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e
原文节选
第三条（节选）　鼓励客运出租汽车行业实行规模化、集约化经营。
鼓励事项
-/
def check_3c95bba14146_3 : Rule := ⟨.encourage, "", none, "客运出租汽车行业实行规模化、集约化经营"⟩
theorem rule_3c95bba14146_3 (e : Evidence) (c : Claim) :
    review check_3c95bba14146_3 e c = .matchesText ↔ applies check_3c95bba14146_3 e c :=
  matches_iff check_3c95bba14146_3 e c
example : tests check_3c95bba14146_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第七条（节选）　鼓励自然人、法人或者其他组织以投资、捐赠、提供志愿服务等方式参与居民养老服务保障工作。
鼓励事项
-/
def check_f9d788f9021c_7 : Rule := ⟨.encourage, "", none, "自然人、法人或者其他组织以投资、捐赠、提供志愿服务等方式参与居民养老服务保障工作"⟩
theorem rule_f9d788f9021c_7 (e : Evidence) (c : Claim) :
    review check_f9d788f9021c_7 e c = .matchesText ↔ applies check_f9d788f9021c_7 e c :=
  matches_iff check_f9d788f9021c_7 e c
example : tests check_f9d788f9021c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第三十五条（节选）　鼓励养老机构投保责任保险。
鼓励事项
-/
def check_f9d788f9021c_35 : Rule := ⟨.encourage, "", none, "养老机构投保责任保险"⟩
theorem rule_f9d788f9021c_35 (e : Evidence) (c : Claim) :
    review check_f9d788f9021c_35 e c = .matchesText ↔ applies check_f9d788f9021c_35 e c :=
  matches_iff check_f9d788f9021c_35 e c
example : tests check_f9d788f9021c_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第四十六条（节选）　支持医养结合型养老机构发展。
支持事项
-/
def check_f9d788f9021c_46 : Rule := ⟨.support, "", none, "医养结合型养老机构发展"⟩
theorem rule_f9d788f9021c_46 (e : Evidence) (c : Claim) :
    review check_f9d788f9021c_46 e c = .matchesText ↔ applies check_f9d788f9021c_46 e c :=
  matches_iff check_f9d788f9021c_46 e c
example : tests check_f9d788f9021c_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第四十九条（节选）　鼓励基层医疗卫生机构、康复疗养机构等为行动不便的老年人提供上门服务。
鼓励事项
-/
def check_f9d788f9021c_49 : Rule := ⟨.encourage, "", none, "基层医疗卫生机构、康复疗养机构等为行动不便的老年人提供上门服务"⟩
theorem rule_f9d788f9021c_49 (e : Evidence) (c : Claim) :
    review check_f9d788f9021c_49 e c = .matchesText ↔ applies check_f9d788f9021c_49 e c :=
  matches_iff check_f9d788f9021c_49 e c
example : tests check_f9d788f9021c_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第二十七条（节选）　鼓励自媒体刊发、传播积极向上的文明用语、视频等宣传品。
鼓励事项
-/
def check_7605d4e0e6dc_27 : Rule := ⟨.encourage, "", none, "自媒体刊发、传播积极向上的文明用语、视频等宣传品"⟩
theorem rule_7605d4e0e6dc_27 (e : Evidence) (c : Claim) :
    review check_7605d4e0e6dc_27 e c = .matchesText ↔ applies check_7605d4e0e6dc_27 e c :=
  matches_iff check_7605d4e0e6dc_27 e c
example : tests check_7605d4e0e6dc_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第三十四条（节选）　鼓励全社会关爱空巢老人、留守儿童、失独家庭、残疾人和外来务工人员未成年子女。
鼓励事项
-/
def check_7605d4e0e6dc_34 : Rule := ⟨.encourage, "", none, "全社会关爱空巢老人、留守儿童、失独家庭、残疾人和外来务工人员未成年子女"⟩
theorem rule_7605d4e0e6dc_34 (e : Evidence) (c : Claim) :
    review check_7605d4e0e6dc_34 e c = .matchesText ↔ applies check_7605d4e0e6dc_34 e c :=
  matches_iff check_7605d4e0e6dc_34 e c
example : tests check_7605d4e0e6dc_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第三十六条（节选）　鼓励和支持公民采用海葬、树葬等方式安葬。
鼓励与支持事项
-/
def check_7605d4e0e6dc_36 : Rule := ⟨.both, "", none, "公民采用海葬、树葬等方式安葬"⟩
theorem rule_7605d4e0e6dc_36 (e : Evidence) (c : Claim) :
    review check_7605d4e0e6dc_36 e c = .matchesText ↔ applies check_7605d4e0e6dc_36 e c :=
  matches_iff check_7605d4e0e6dc_36 e c
example : tests check_7605d4e0e6dc_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第三十七条（节选）　鼓励企业对本单位职工文明行为进行表彰和奖励。
鼓励事项
-/
def check_7605d4e0e6dc_37 : Rule := ⟨.encourage, "", none, "企业对本单位职工文明行为进行表彰和奖励"⟩
theorem rule_7605d4e0e6dc_37 (e : Evidence) (c : Claim) :
    review check_7605d4e0e6dc_37 e c = .matchesText ↔ applies check_7605d4e0e6dc_37 e c :=
  matches_iff check_7605d4e0e6dc_37 e c
example : tests check_7605d4e0e6dc_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第十六条（节选）　支持符合条件的生产经营者通过股权融资、债券发行等方式拓宽融资渠道。
支持事项
-/
def check_f1b72052fde5_16 : Rule := ⟨.support, "", some "符合条件的", "生产经营者通过股权融资、债券发行等方式拓宽融资渠道"⟩
theorem rule_f1b72052fde5_16 (e : Evidence) (c : Claim) :
    review check_f1b72052fde5_16 e c = .matchesText ↔ applies check_f1b72052fde5_16 e c :=
  matches_iff check_f1b72052fde5_16 e c
example : tests check_f1b72052fde5_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第二十二条（节选）　支持对文登西洋参根、茎、叶、花、果实、种子等部位有效成分的提取、功效研究与综合利用。
支持事项
-/
def check_f1b72052fde5_22 : Rule := ⟨.support, "", none, "对文登西洋参根、茎、叶、花、果实、种子等部位有效成分的提取、功效研究与综合利用"⟩
theorem rule_f1b72052fde5_22 (e : Evidence) (c : Claim) :
    review check_f1b72052fde5_22 e c = .matchesText ↔ applies check_f1b72052fde5_22 e c :=
  matches_iff check_f1b72052fde5_22 e c
example : tests check_f1b72052fde5_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第二十四条（节选）　鼓励文登西洋参生产经营者创建企业特色品牌。
鼓励事项
-/
def check_f1b72052fde5_24 : Rule := ⟨.encourage, "", none, "文登西洋参生产经营者创建企业特色品牌"⟩
theorem rule_f1b72052fde5_24 (e : Evidence) (c : Claim) :
    review check_f1b72052fde5_24 e c = .matchesText ↔ applies check_f1b72052fde5_24 e c :=
  matches_iff check_f1b72052fde5_24 e c
example : tests check_f1b72052fde5_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四十七条（节选）　鼓励单位和个人向海上搜救事业进行捐赠。
鼓励事项
-/
def check_8fc48d1f0467_47 : Rule := ⟨.encourage, "", none, "单位和个人向海上搜救事业进行捐赠"⟩
theorem rule_8fc48d1f0467_47 (e : Evidence) (c : Claim) :
    review check_8fc48d1f0467_47 e c = .matchesText ↔ applies check_8fc48d1f0467_47 e c :=
  matches_iff check_8fc48d1f0467_47 e c
example : tests check_8fc48d1f0467_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六条（节选）　鼓励公民、法人和其他组织积极参与精致城市建设活动。
鼓励事项
-/
def check_a351da003a05_6 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织积极参与精致城市建设活动"⟩
theorem rule_a351da003a05_6 (e : Evidence) (c : Claim) :
    review check_a351da003a05_6 e c = .matchesText ↔ applies check_a351da003a05_6 e c :=
  matches_iff check_a351da003a05_6 e c
example : tests check_a351da003a05_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四十条（节选）　鼓励在居民小区停车场所集中设置电动自行车、摩托车充电设施设备。
鼓励事项
-/
def check_a351da003a05_40 : Rule := ⟨.encourage, "", none, "在居民小区停车场所集中设置电动自行车、摩托车充电设施设备"⟩
theorem rule_a351da003a05_40 (e : Evidence) (c : Claim) :
    review check_a351da003a05_40 e c = .matchesText ↔ applies check_a351da003a05_40 e c :=
  matches_iff check_a351da003a05_40 e c
example : tests check_a351da003a05_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五十一条（节选）　鼓励屋顶、阳台、外立面等以建筑物、构筑物为载体的立体绿化。
鼓励事项
-/
def check_a351da003a05_51 : Rule := ⟨.encourage, "", none, "屋顶、阳台、外立面等以建筑物、构筑物为载体的立体绿化"⟩
theorem rule_a351da003a05_51 (e : Evidence) (c : Claim) :
    review check_a351da003a05_51 e c = .matchesText ↔ applies check_a351da003a05_51 e c :=
  matches_iff check_a351da003a05_51 e c
example : tests check_a351da003a05_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六十三条（节选）　鼓励社会资本投资建设的各类文化设施向公众免费开放。
鼓励事项
-/
def check_a351da003a05_63 : Rule := ⟨.encourage, "", none, "社会资本投资建设的各类文化设施向公众免费开放"⟩
theorem rule_a351da003a05_63 (e : Evidence) (c : Claim) :
    review check_a351da003a05_63 e c = .matchesText ↔ applies check_a351da003a05_63 e c :=
  matches_iff check_a351da003a05_63 e c
example : tests check_a351da003a05_63 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六十四条（节选）　鼓励社会资本投资建设的各类体育健身设施向公众免费开放。
鼓励事项
-/
def check_a351da003a05_64 : Rule := ⟨.encourage, "", none, "社会资本投资建设的各类体育健身设施向公众免费开放"⟩
theorem rule_a351da003a05_64 (e : Evidence) (c : Claim) :
    review check_a351da003a05_64 e c = .matchesText ↔ applies check_a351da003a05_64 e c :=
  matches_iff check_a351da003a05_64 e c
example : tests check_a351da003a05_64 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三十二条（节选）　鼓励和支持使用再生水、集蓄雨水、海水及淡化海水、矿坑（井）水、微咸水等非常规水。
鼓励与支持事项
-/
def check_96c2df1d4fe3_32 : Rule := ⟨.both, "", none, "使用再生水、集蓄雨水、海水及淡化海水、矿坑（井）水、微咸水等非常规水"⟩
theorem rule_96c2df1d4fe3_32 (e : Evidence) (c : Claim) :
    review check_96c2df1d4fe3_32 e c = .matchesText ↔ applies check_96c2df1d4fe3_32 e c :=
  matches_iff check_96c2df1d4fe3_32 e c
example : tests check_96c2df1d4fe3_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
