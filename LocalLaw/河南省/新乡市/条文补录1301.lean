import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第二十九条（节选）　中小学校、幼儿园围墙外，不得倚建各种建筑物、构筑物及其他设施。
直接禁止行为
-/
def check_bc5d833a08e2_29 : Rule := ⟨.direct, "中小学校、幼儿园围墙外，", "", "倚建各种建筑物、构筑物及其他设施"⟩
theorem rule_bc5d833a08e2_29 (e : Evidence) :
    review check_bc5d833a08e2_29 e = .conflict ↔ conflictFacts check_bc5d833a08e2_29 e :=
  conflict_iff check_bc5d833a08e2_29 e
example : tests check_bc5d833a08e2_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第三十九条（节选）　禁止在河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动。
直接禁止行为
-/
def check_83843349cb10_39 : Rule := ⟨.direct, "", "", "在河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动"⟩
theorem rule_83843349cb10_39 (e : Evidence) :
    review check_83843349cb10_39 e = .conflict ↔ conflictFacts check_83843349cb10_39 e :=
  conflict_iff check_83843349cb10_39 e
example : tests check_83843349cb10_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第十七条（节选）　禁止占用城市道路两侧的公共区域从事经营性车辆维修、清洗和装饰。
直接禁止行为
-/
def check_c7acdcf67786_17 : Rule := ⟨.direct, "", "", "占用城市道路两侧的公共区域从事经营性车辆维修、清洗和装饰"⟩
theorem rule_c7acdcf67786_17 (e : Evidence) :
    review check_c7acdcf67786_17 e = .conflict ↔ conflictFacts check_c7acdcf67786_17 e :=
  conflict_iff check_c7acdcf67786_17 e
example : tests check_c7acdcf67786_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第二十五条（节选）　任何单位和个人不得擅自占用城市绿地；
擅自行为限制
-/
def check_bb090d543ca6_25 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "占用城市绿地"⟩
theorem rule_bb090d543ca6_25 (e : Evidence) :
    review check_bb090d543ca6_25 e = .conflict ↔ conflictFacts check_bb090d543ca6_25 e :=
  conflict_iff check_bb090d543ca6_25 e
example : tests check_bb090d543ca6_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第十一条（节选）　其他任何单位和个人不得擅自向社会发布重污染天气预警信息。
擅自行为限制
-/
def check_91996095d3f3_11 : Rule := ⟨.unilateral, "其他任何单位和个人", "擅自", "向社会发布重污染天气预警信息"⟩
theorem rule_91996095d3f3_11 (e : Evidence) :
    review check_91996095d3f3_11 e = .conflict ↔ conflictFacts check_91996095d3f3_11 e :=
  conflict_iff check_91996095d3f3_11 e
example : tests check_91996095d3f3_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第二十条（节选）　禁止生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂；
直接禁止行为
-/
def check_91996095d3f3_20 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂"⟩
theorem rule_91996095d3f3_20 (e : Evidence) :
    review check_91996095d3f3_20 e = .conflict ↔ conflictFacts check_91996095d3f3_20 e :=
  conflict_iff check_91996095d3f3_20 e
example : tests check_91996095d3f3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第二十七条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶、树枝、枯草等产生烟尘污染的物质。
直接禁止行为
-/
def check_91996095d3f3_27 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶、树枝、枯草等产生烟尘污染的物质"⟩
theorem rule_91996095d3f3_27 (e : Evidence) :
    review check_91996095d3f3_27 e = .conflict ↔ conflictFacts check_91996095d3f3_27 e :=
  conflict_iff check_91996095d3f3_27 e
example : tests check_91996095d3f3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第二十八条（节选）　禁止非法焚烧电子废弃物、油毡、橡胶、塑料、皮革、沥青、垃圾等产生有毒有害、恶臭或者强烈异味气体的物质。
直接禁止行为
-/
def check_91996095d3f3_28 : Rule := ⟨.direct, "", "", "非法焚烧电子废弃物、油毡、橡胶、塑料、皮革、沥青、垃圾等产生有毒有害、恶臭或者强烈异味气体的物质"⟩
theorem rule_91996095d3f3_28 (e : Evidence) :
    review check_91996095d3f3_28 e = .conflict ↔ conflictFacts check_91996095d3f3_28 e :=
  conflict_iff check_91996095d3f3_28 e
example : tests check_91996095d3f3_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第三十条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_91996095d3f3_30 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_91996095d3f3_30 (e : Evidence) :
    review check_91996095d3f3_30 e = .conflict ↔ conflictFacts check_91996095d3f3_30 e :=
  conflict_iff check_91996095d3f3_30 e
example : tests check_91996095d3f3_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第十条（节选）　禁止设置桥体广告、高立柱大型广告、屋（楼）顶广告。
直接禁止行为
-/
def check_fc66f68e80e6_10 : Rule := ⟨.direct, "", "", "设置桥体广告、高立柱大型广告、屋（楼）顶广告"⟩
theorem rule_fc66f68e80e6_10 (e : Evidence) :
    review check_fc66f68e80e6_10 e = .conflict ↔ conflictFacts check_fc66f68e80e6_10 e :=
  conflict_iff check_fc66f68e80e6_10 e
example : tests check_fc66f68e80e6_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第十九条（节选）　户外公益广告设施不得发布或者变相发布商业广告。
直接禁止行为
-/
def check_fc66f68e80e6_19 : Rule := ⟨.direct, "户外公益广告设施", "", "发布或者变相发布商业广告"⟩
theorem rule_fc66f68e80e6_19 (e : Evidence) :
    review check_fc66f68e80e6_19 e = .conflict ↔ conflictFacts check_fc66f68e80e6_19 e :=
  conflict_iff check_fc66f68e80e6_19 e
example : tests check_fc66f68e80e6_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二十条（节选）　禁止擅自填堵、覆盖、占用河道沟叉及与河道相连通的坑塘。
擅自行为限制
-/
def check_1804721f0bae_20 : Rule := ⟨.unilateral, "", "擅自", "填堵、覆盖、占用河道沟叉及与河道相连通的坑塘"⟩
theorem rule_1804721f0bae_20 (e : Evidence) :
    review check_1804721f0bae_20 e = .conflict ↔ conflictFacts check_1804721f0bae_20 e :=
  conflict_iff check_1804721f0bae_20 e
example : tests check_1804721f0bae_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第二十四条（节选）　供热期内，热生产企业、热经营企业不得擅自停业、歇业。
擅自行为限制
-/
def check_31d9dd2d0ee7_24 : Rule := ⟨.unilateral, "供热期内，热生产企业、热经营企业", "擅自", "停业、歇业"⟩
theorem rule_31d9dd2d0ee7_24 (e : Evidence) :
    review check_31d9dd2d0ee7_24 e = .conflict ↔ conflictFacts check_31d9dd2d0ee7_24 e :=
  conflict_iff check_31d9dd2d0ee7_24 e
example : tests check_31d9dd2d0ee7_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
