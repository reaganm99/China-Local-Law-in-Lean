import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第三十条（节选）　城市树木不得随意移植。
直接禁止行为
-/
def check_2f3a3e84ee96_30 : Rule := ⟨.direct, "城市树木", "", "随意移植"⟩
theorem rule_2f3a3e84ee96_30 (e : Evidence) :
    review check_2f3a3e84ee96_30 e = .conflict ↔ conflictFacts check_2f3a3e84ee96_30 e :=
  conflict_iff check_2f3a3e84ee96_30 e
example : tests check_2f3a3e84ee96_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第十四条（节选）　重点管理区内不得饲养、繁殖、经营危险犬只。
直接禁止行为
-/
def check_de6a1a24cc7b_14 : Rule := ⟨.direct, "重点管理区内", "", "饲养、繁殖、经营危险犬只"⟩
theorem rule_de6a1a24cc7b_14 (e : Evidence) :
    review check_de6a1a24cc7b_14 e = .conflict ↔ conflictFacts check_de6a1a24cc7b_14 e :=
  conflict_iff check_de6a1a24cc7b_14 e
example : tests check_de6a1a24cc7b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第十五条（节选）　本市城市建成区、县（市）人民政府所在地镇建成区原则上不得设置临时农贸市场。
直接禁止行为
-/
def check_9ea75464c5aa_15 : Rule := ⟨.direct, "本市城市建成区、县（市）人民政府所在地镇建成区原则上", "", "设置临时农贸市场"⟩
theorem rule_9ea75464c5aa_15 (e : Evidence) :
    review check_9ea75464c5aa_15 e = .conflict ↔ conflictFacts check_9ea75464c5aa_15 e :=
  conflict_iff check_9ea75464c5aa_15 e
example : tests check_9ea75464c5aa_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第十四条（节选）　临街建（构）筑物的顶部、阳台、平台、外走廊、外立面，不得堆放、吊挂有碍市容的物品。
直接禁止行为
-/
def check_51a243f639ad_14 : Rule := ⟨.direct, "临街建（构）筑物的顶部、阳台、平台、外走廊、外立面，", "", "堆放、吊挂有碍市容的物品"⟩
theorem rule_51a243f639ad_14 (e : Evidence) :
    review check_51a243f639ad_14 e = .conflict ↔ conflictFacts check_51a243f639ad_14 e :=
  conflict_iff check_51a243f639ad_14 e
example : tests check_51a243f639ad_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第十七条（节选）　任何单位和个人未经批准不得占用城市道路、人行道、桥梁、人行天桥、地下通道、广场以及其他公共场所从事设摊、兜售等经营活动。
须事先取得批准
-/
def check_51a243f639ad_17 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "占用城市道路、人行道、桥梁、人行天桥、地下通道、广场以及其他公共场所从事设摊、兜售等经营活动"⟩
theorem rule_51a243f639ad_17 (e : Evidence) :
    review check_51a243f639ad_17 e = .conflict ↔ conflictFacts check_51a243f639ad_17 e :=
  conflict_iff check_51a243f639ad_17 e
example : tests check_51a243f639ad_17 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第二十五条（节选）　任何单位和个人不得擅自占用城市道路、人行道等公共场所施划停车泊位；
擅自行为限制
-/
def check_51a243f639ad_25 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "占用城市道路、人行道等公共场所施划停车泊位"⟩
theorem rule_51a243f639ad_25 (e : Evidence) :
    review check_51a243f639ad_25 e = .conflict ↔ conflictFacts check_51a243f639ad_25 e :=
  conflict_iff check_51a243f639ad_25 e
example : tests check_51a243f639ad_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第二十六条（节选）　任何单位和个人未经批准不得设置大型户外广告设施。
须事先取得批准
-/
def check_51a243f639ad_26 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "设置大型户外广告设施"⟩
theorem rule_51a243f639ad_26 (e : Evidence) :
    review check_51a243f639ad_26 e = .conflict ↔ conflictFacts check_51a243f639ad_26 e :=
  conflict_iff check_51a243f639ad_26 e
example : tests check_51a243f639ad_26 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第四十条（节选）　不得改变其用途。
直接禁止行为
-/
def check_51a243f639ad_40 : Rule := ⟨.direct, "", "", "改变其用途"⟩
theorem rule_51a243f639ad_40 (e : Evidence) :
    review check_51a243f639ad_40 e = .conflict ↔ conflictFacts check_51a243f639ad_40 e :=
  conflict_iff check_51a243f639ad_40 e
example : tests check_51a243f639ad_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十四条（节选）　禁止在居住区、商住综合楼、机关、科研单位、学校、医院、疗养院等环境敏感区域从事产生噪声、污水、固体废物、粉尘等污染的宝石加工活动。
直接禁止行为
-/
def check_eced47e0f1b6_14 : Rule := ⟨.direct, "", "", "在居住区、商住综合楼、机关、科研单位、学校、医院、疗养院等环境敏感区域从事产生噪声、污水、固体废物、粉尘等污染的宝石加工活动"⟩
theorem rule_eced47e0f1b6_14 (e : Evidence) :
    review check_eced47e0f1b6_14 e = .conflict ↔ conflictFacts check_eced47e0f1b6_14 e :=
  conflict_iff check_eced47e0f1b6_14 e
example : tests check_eced47e0f1b6_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第二十一条（节选）　宝石加工单位和个人用电不得危害供电、用电安全和扰乱供电、用电秩序。
直接禁止行为
-/
def check_eced47e0f1b6_21 : Rule := ⟨.direct, "宝石加工单位和个人用电", "", "危害供电、用电安全和扰乱供电、用电秩序"⟩
theorem rule_eced47e0f1b6_21 (e : Evidence) :
    review check_eced47e0f1b6_21 e = .conflict ↔ conflictFacts check_eced47e0f1b6_21 e :=
  conflict_iff check_eced47e0f1b6_21 e
example : tests check_eced47e0f1b6_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第二十一条（节选）　禁止以歪曲、丑化、亵渎、否定等方式利用红色文化遗存。
直接禁止行为
-/
def check_63389f3fca5b_21 : Rule := ⟨.direct, "", "", "以歪曲、丑化、亵渎、否定等方式利用红色文化遗存"⟩
theorem rule_63389f3fca5b_21 (e : Evidence) :
    review check_63389f3fca5b_21 e = .conflict ↔ conflictFacts check_63389f3fca5b_21 e :=
  conflict_iff check_63389f3fca5b_21 e
example : tests check_63389f3fca5b_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
