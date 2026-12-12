import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第十三条（节选）　严禁乱拆、乱建、乱改、乱占。
直接禁止行为
-/
def check_12c9344db151_13 : Rule := ⟨.direct, "", "", "乱拆、乱建、乱改、乱占"⟩
theorem rule_12c9344db151_13 (e : Evidence) :
    review check_12c9344db151_13 e = .conflict ↔ conflictFacts check_12c9344db151_13 e :=
  conflict_iff check_12c9344db151_13 e
example : tests check_12c9344db151_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十条（节选）　各乡（镇）文化站不得收藏文物。
直接禁止行为
-/
def check_12c9344db151_30 : Rule := ⟨.direct, "各乡（镇）文化站", "", "收藏文物"⟩
theorem rule_12c9344db151_30 (e : Evidence) :
    review check_12c9344db151_30 e = .conflict ↔ conflictFacts check_12c9344db151_30 e :=
  conflict_iff check_12c9344db151_30 e
example : tests check_12c9344db151_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第二十二条（节选）　禁养区内不得从事规模化畜禽养殖。
直接禁止行为
-/
def check_935c4c01bb83_22 : Rule := ⟨.direct, "禁养区内", "", "从事规模化畜禽养殖"⟩
theorem rule_935c4c01bb83_22 (e : Evidence) :
    review check_935c4c01bb83_22 e = .conflict ↔ conflictFacts check_935c4c01bb83_22 e :=
  conflict_iff check_935c4c01bb83_22 e
example : tests check_935c4c01bb83_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第三十二条（节选）　建设单位不得承诺或者诱导物业买受人实施违法建设或者违法装修；
直接禁止行为
-/
def check_f5f9713e0230_32 : Rule := ⟨.direct, "建设单位", "", "承诺或者诱导物业买受人实施违法建设或者违法装修"⟩
theorem rule_f5f9713e0230_32 (e : Evidence) :
    review check_f5f9713e0230_32 e = .conflict ↔ conflictFacts check_f5f9713e0230_32 e :=
  conflict_iff check_f5f9713e0230_32 e
example : tests check_f5f9713e0230_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第十一条（节选）　禁止个人在重点管理区内销售、饲养烈性犬、大型犬。
直接禁止行为
-/
def check_9b3fd1a20095_11 : Rule := ⟨.direct, "", "", "个人在重点管理区内销售、饲养烈性犬、大型犬"⟩
theorem rule_9b3fd1a20095_11 (e : Evidence) :
    review check_9b3fd1a20095_11 e = .conflict ↔ conflictFacts check_9b3fd1a20095_11 e :=
  conflict_iff check_9b3fd1a20095_11 e
example : tests check_9b3fd1a20095_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第十八条（节选）　禁止占用居民小区公共楼顶、楼道、通道、地下室、地下车库等公共区域饲养犬只。
直接禁止行为
-/
def check_9b3fd1a20095_18 : Rule := ⟨.direct, "", "", "占用居民小区公共楼顶、楼道、通道、地下室、地下车库等公共区域饲养犬只"⟩
theorem rule_9b3fd1a20095_18 (e : Evidence) :
    review check_9b3fd1a20095_18 e = .conflict ↔ conflictFacts check_9b3fd1a20095_18 e :=
  conflict_iff check_9b3fd1a20095_18 e
example : tests check_9b3fd1a20095_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第二十三条（节选）　县乡公路两侧边沟（截水沟、坡脚护坡道）外缘县道10米、乡道5米建筑控制区内，严禁修建建筑物和地面构筑物。
直接禁止行为
-/
def check_488d2070ba75_23 : Rule := ⟨.direct, "县乡公路两侧边沟（截水沟、坡脚护坡道）外缘县道10米、乡道5米建筑控制区内，", "", "修建建筑物和地面构筑物"⟩
theorem rule_488d2070ba75_23 (e : Evidence) :
    review check_488d2070ba75_23 e = .conflict ↔ conflictFacts check_488d2070ba75_23 e :=
  conflict_iff check_488d2070ba75_23 e
example : tests check_488d2070ba75_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第十四条（节选）　任何单位、组织和个人不得侵占、破坏中小学校、幼儿园用地及教育教学设施；
直接禁止行为
-/
def check_9ad8c88dbd6b_14 : Rule := ⟨.direct, "任何单位、组织和个人", "", "侵占、破坏中小学校、幼儿园用地及教育教学设施"⟩
theorem rule_9ad8c88dbd6b_14 (e : Evidence) :
    review check_9ad8c88dbd6b_14 e = .conflict ↔ conflictFacts check_9ad8c88dbd6b_14 e :=
  conflict_iff check_9ad8c88dbd6b_14 e
example : tests check_9ad8c88dbd6b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十六条（节选）　在城市主要街道临街建筑物的阳台、平台、外走廊和窗外，不得违反规定吊挂或者堆放有碍市容的物品。
直接禁止行为
-/
def check_093afb1bf54f_16 : Rule := ⟨.direct, "在城市主要街道临街建筑物的阳台、平台、外走廊和窗外，", "", "违反规定吊挂或者堆放有碍市容的物品"⟩
theorem rule_093afb1bf54f_16 (e : Evidence) :
    review check_093afb1bf54f_16 e = .conflict ↔ conflictFacts check_093afb1bf54f_16 e :=
  conflict_iff check_093afb1bf54f_16 e
example : tests check_093afb1bf54f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二十条（节选）　经营者不得越界经营。
直接禁止行为
-/
def check_093afb1bf54f_20 : Rule := ⟨.direct, "经营者", "", "越界经营"⟩
theorem rule_093afb1bf54f_20 (e : Evidence) :
    review check_093afb1bf54f_20 e = .conflict ↔ conflictFacts check_093afb1bf54f_20 e :=
  conflict_iff check_093afb1bf54f_20 e
example : tests check_093afb1bf54f_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二十九条（节选）　禁止改变环境卫生设施、场所的使用性质。
直接禁止行为
-/
def check_093afb1bf54f_29 : Rule := ⟨.direct, "", "", "改变环境卫生设施、场所的使用性质"⟩
theorem rule_093afb1bf54f_29 (e : Evidence) :
    review check_093afb1bf54f_29 e = .conflict ↔ conflictFacts check_093afb1bf54f_29 e :=
  conflict_iff check_093afb1bf54f_29 e
example : tests check_093afb1bf54f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第三十条（节选）　禁止向花坛（池）、绿化带、污水井、雨水井、河渠内倾倒、堆放、丢弃、抛撒或者遗撒生活垃圾、建筑垃圾。
直接禁止行为
-/
def check_093afb1bf54f_30 : Rule := ⟨.direct, "", "", "向花坛（池）、绿化带、污水井、雨水井、河渠内倾倒、堆放、丢弃、抛撒或者遗撒生活垃圾、建筑垃圾"⟩
theorem rule_093afb1bf54f_30 (e : Evidence) :
    review check_093afb1bf54f_30 e = .conflict ↔ conflictFacts check_093afb1bf54f_30 e :=
  conflict_iff check_093afb1bf54f_30 e
example : tests check_093afb1bf54f_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第二十四条（节选）　永久性绿地不得占用或者改变其用途。
直接禁止行为
-/
def check_c00ed16539d1_24 : Rule := ⟨.direct, "永久性绿地", "", "占用或者改变其用途"⟩
theorem rule_c00ed16539d1_24 (e : Evidence) :
    review check_c00ed16539d1_24 e = .conflict ↔ conflictFacts check_c00ed16539d1_24 e :=
  conflict_iff check_c00ed16539d1_24 e
example : tests check_c00ed16539d1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第十二条（节选）　禁止非法占用城市绿线范围内的用地。
直接禁止行为
-/
def check_5c446d6390f4_12 : Rule := ⟨.direct, "", "", "非法占用城市绿线范围内的用地"⟩
theorem rule_5c446d6390f4_12 (e : Evidence) :
    review check_5c446d6390f4_12 e = .conflict ↔ conflictFacts check_5c446d6390f4_12 e :=
  conflict_iff check_5c446d6390f4_12 e
example : tests check_5c446d6390f4_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第十三条（节选）　在城市绿线范围内，任何单位和个人不得进行拦河截溪、取土采石、设置垃圾场、排放污水以及其他对生态环境构成破坏的活动。
直接禁止行为
-/
def check_5c446d6390f4_13 : Rule := ⟨.direct, "在城市绿线范围内，任何单位和个人", "", "进行拦河截溪、取土采石、设置垃圾场、排放污水以及其他对生态环境构成破坏的活动"⟩
theorem rule_5c446d6390f4_13 (e : Evidence) :
    review check_5c446d6390f4_13 e = .conflict ↔ conflictFacts check_5c446d6390f4_13 e :=
  conflict_iff check_5c446d6390f4_13 e
example : tests check_5c446d6390f4_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第十七条（节选）　禁止任何单位和个人到种子基地套购玉米种子。
直接禁止行为
-/
def check_0fd3b75f2297_17 : Rule := ⟨.direct, "", "", "任何单位和个人到种子基地套购玉米种子"⟩
theorem rule_0fd3b75f2297_17 (e : Evidence) :
    review check_0fd3b75f2297_17 e = .conflict ↔ conflictFacts check_0fd3b75f2297_17 e :=
  conflict_iff check_0fd3b75f2297_17 e
example : tests check_0fd3b75f2297_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第十八条（节选）　禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_93b9ec6be6c3_18 : Rule := ⟨.direct, "禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_93b9ec6be6c3_18 (e : Evidence) :
    review check_93b9ec6be6c3_18 e = .conflict ↔ conflictFacts check_93b9ec6be6c3_18 e :=
  conflict_iff check_93b9ec6be6c3_18 e
example : tests check_93b9ec6be6c3_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十二条（节选）　医院、学校、幼儿园、养老院等场所内禁止使用高挥发性有机物含量的产品。
直接禁止行为
-/
def check_93b9ec6be6c3_22 : Rule := ⟨.direct, "医院、学校、幼儿园、养老院等场所内", "", "使用高挥发性有机物含量的产品"⟩
theorem rule_93b9ec6be6c3_22 (e : Evidence) :
    review check_93b9ec6be6c3_22 e = .conflict ↔ conflictFacts check_93b9ec6be6c3_22 e :=
  conflict_iff check_93b9ec6be6c3_22 e
example : tests check_93b9ec6be6c3_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十九条（节选）　禁止生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂；
直接禁止行为
-/
def check_93b9ec6be6c3_29 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂"⟩
theorem rule_93b9ec6be6c3_29 (e : Evidence) :
    review check_93b9ec6be6c3_29 e = .conflict ↔ conflictFacts check_93b9ec6be6c3_29 e :=
  conflict_iff check_93b9ec6be6c3_29 e
example : tests check_93b9ec6be6c3_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第三十五条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧农作物秸秆、落叶、树枝、枯草等产生烟尘污染的物质。
直接禁止行为
-/
def check_93b9ec6be6c3_35 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧农作物秸秆、落叶、树枝、枯草等产生烟尘污染的物质"⟩
theorem rule_93b9ec6be6c3_35 (e : Evidence) :
    review check_93b9ec6be6c3_35 e = .conflict ↔ conflictFacts check_93b9ec6be6c3_35 e :=
  conflict_iff check_93b9ec6be6c3_35 e
example : tests check_93b9ec6be6c3_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第三十七条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_93b9ec6be6c3_37 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_93b9ec6be6c3_37 (e : Evidence) :
    review check_93b9ec6be6c3_37 e = .conflict ↔ conflictFacts check_93b9ec6be6c3_37 e :=
  conflict_iff check_93b9ec6be6c3_37 e
example : tests check_93b9ec6be6c3_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二十五条（节选）　严禁占用城市道路作为商品交易市场。
直接禁止行为
-/
def check_9ed1898c7425_25 : Rule := ⟨.direct, "", "", "占用城市道路作为商品交易市场"⟩
theorem rule_9ed1898c7425_25 (e : Evidence) :
    review check_9ed1898c7425_25 e = .conflict ↔ conflictFacts check_9ed1898c7425_25 e :=
  conflict_iff check_9ed1898c7425_25 e
example : tests check_9ed1898c7425_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第十一条（节选）　公园内禁止建设与公园功能、水利工程设施无关的各种设施。
直接禁止行为
-/
def check_2c8faa8e105d_11 : Rule := ⟨.direct, "公园内", "", "建设与公园功能、水利工程设施无关的各种设施"⟩
theorem rule_2c8faa8e105d_11 (e : Evidence) :
    review check_2c8faa8e105d_11 e = .conflict ↔ conflictFacts check_2c8faa8e105d_11 e :=
  conflict_iff check_2c8faa8e105d_11 e
example : tests check_2c8faa8e105d_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第十五条（节选）　禁止破坏、毁损公园等绿地的牡丹植株以及保护设施、保护标志。
直接禁止行为
-/
def check_7028c42ba2d4_15 : Rule := ⟨.direct, "", "", "破坏、毁损公园等绿地的牡丹植株以及保护设施、保护标志"⟩
theorem rule_7028c42ba2d4_15 (e : Evidence) :
    review check_7028c42ba2d4_15 e = .conflict ↔ conflictFacts check_7028c42ba2d4_15 e :=
  conflict_iff check_7028c42ba2d4_15 e
example : tests check_7028c42ba2d4_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第十六条（节选）　禁止擅自改变牡丹观赏园的用地性质和用途。
擅自行为限制
-/
def check_7028c42ba2d4_16 : Rule := ⟨.unilateral, "", "擅自", "改变牡丹观赏园的用地性质和用途"⟩
theorem rule_7028c42ba2d4_16 (e : Evidence) :
    review check_7028c42ba2d4_16 e = .conflict ↔ conflictFacts check_7028c42ba2d4_16 e :=
  conflict_iff check_7028c42ba2d4_16 e
example : tests check_7028c42ba2d4_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第二十三条（节选）　任何单位和个人未经批准不得占用湿地或者改变湿地用途。
须事先取得批准
-/
def check_feaebb307d06_23 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "占用湿地或者改变湿地用途"⟩
theorem rule_feaebb307d06_23 (e : Evidence) :
    review check_feaebb307d06_23 e = .conflict ↔ conflictFacts check_feaebb307d06_23 e :=
  conflict_iff check_feaebb307d06_23 e
example : tests check_feaebb307d06_23 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第十四条（节选）　非本市市区常住户口或者暂住户口的公民，不得在本市市区内发动、组织、参加市区公民的集会、游行、示威。
直接禁止行为
-/
def check_75a7336ad78d_14 : Rule := ⟨.direct, "非本市市区常住户口或者暂住户口的公民，", "", "在本市市区内发动、组织、参加市区公民的集会、游行、示威"⟩
theorem rule_75a7336ad78d_14 (e : Evidence) :
    review check_75a7336ad78d_14 e = .conflict ↔ conflictFacts check_75a7336ad78d_14 e :=
  conflict_iff check_75a7336ad78d_14 e
example : tests check_75a7336ad78d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第十七条（节选）　集会、游行、示威应坚持自愿的原则，任何人不得胁迫、欺骗他人参加或者阻拦他人中途退出违背个人意愿的集会、游行、示威。
直接禁止行为
-/
def check_75a7336ad78d_17 : Rule := ⟨.direct, "集会、游行、示威应坚持自愿的原则，任何人", "", "胁迫、欺骗他人参加或者阻拦他人中途退出违背个人意愿的集会、游行、示威"⟩
theorem rule_75a7336ad78d_17 (e : Evidence) :
    review check_75a7336ad78d_17 e = .conflict ↔ conflictFacts check_75a7336ad78d_17 e :=
  conflict_iff check_75a7336ad78d_17 e
example : tests check_75a7336ad78d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第二十五条（节选）　禁止无证营运、无证驾驶。
直接禁止行为
-/
def check_6b80aebe99ad_25 : Rule := ⟨.direct, "", "", "无证营运、无证驾驶"⟩
theorem rule_6b80aebe99ad_25 (e : Evidence) :
    review check_6b80aebe99ad_25 e = .conflict ↔ conflictFacts check_6b80aebe99ad_25 e :=
  conflict_iff check_6b80aebe99ad_25 e
example : tests check_6b80aebe99ad_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
