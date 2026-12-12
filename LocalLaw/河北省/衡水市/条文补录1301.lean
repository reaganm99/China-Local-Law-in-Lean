import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第二十三条（节选）　禁止携带犬只进入机关、医院、学校、幼儿园、图书馆、公园以及其他设置有犬只禁入标识的公共场所。
直接禁止行为
-/
def check_12861f829f4b_23 : Rule := ⟨.direct, "", "", "携带犬只进入机关、医院、学校、幼儿园、图书馆、公园以及其他设置有犬只禁入标识的公共场所"⟩
theorem rule_12861f829f4b_23 (e : Evidence) :
    review check_12861f829f4b_23 e = .conflict ↔ conflictFacts check_12861f829f4b_23 e :=
  conflict_iff check_12861f829f4b_23 e
example : tests check_12861f829f4b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第二十六条（节选）　禁止自行掩埋或者丢弃犬尸。
直接禁止行为
-/
def check_12861f829f4b_26 : Rule := ⟨.direct, "", "", "自行掩埋或者丢弃犬尸"⟩
theorem rule_12861f829f4b_26 (e : Evidence) :
    review check_12861f829f4b_26 e = .conflict ↔ conflictFacts check_12861f829f4b_26 e :=
  conflict_iff check_12861f829f4b_26 e
example : tests check_12861f829f4b_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第十三条（节选）　禁止将深层地下水作为地下水源热泵系统的水源。
直接禁止行为
-/
def check_c03a27a1bde6_13 : Rule := ⟨.direct, "", "", "将深层地下水作为地下水源热泵系统的水源"⟩
theorem rule_c03a27a1bde6_13 (e : Evidence) :
    review check_c03a27a1bde6_13 e = .conflict ↔ conflictFacts check_c03a27a1bde6_13 e :=
  conflict_iff check_c03a27a1bde6_13 e
example : tests check_c03a27a1bde6_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第九条（节选）　城市饮用水水源保护区内，禁止一切污染水源水质的活动。
直接禁止行为
-/
def check_08883c70dd4b_9 : Rule := ⟨.direct, "城市饮用水水源保护区内，", "", "一切污染水源水质的活动"⟩
theorem rule_08883c70dd4b_9 (e : Evidence) :
    review check_08883c70dd4b_9 e = .conflict ↔ conflictFacts check_08883c70dd4b_9 e :=
  conflict_iff check_08883c70dd4b_9 e
example : tests check_08883c70dd4b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第二十二条（节选）　任何单位和个人未经批准，不得改装、迁移或者拆除城市公共供水设施。
须事先取得批准
-/
def check_08883c70dd4b_22 : Rule := ⟨.prior .approval, "任何单位和个人未经批准，", "未经批准", "改装、迁移或者拆除城市公共供水设施"⟩
theorem rule_08883c70dd4b_22 (e : Evidence) :
    review check_08883c70dd4b_22 e = .conflict ↔ conflictFacts check_08883c70dd4b_22 e :=
  conflict_iff check_08883c70dd4b_22 e
example : tests check_08883c70dd4b_22 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第二十六条（节选）　禁止擅自将自建设施供水管网系统与城市公共供水管网系统连接。
擅自行为限制
-/
def check_08883c70dd4b_26 : Rule := ⟨.unilateral, "", "擅自", "将自建设施供水管网系统与城市公共供水管网系统连接"⟩
theorem rule_08883c70dd4b_26 (e : Evidence) :
    review check_08883c70dd4b_26 e = .conflict ↔ conflictFacts check_08883c70dd4b_26 e :=
  conflict_iff check_08883c70dd4b_26 e
example : tests check_08883c70dd4b_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第十三条（节选）　任何单位和个人不得擅自在公共场地和道路上晾晒农作物及秸秆；
擅自行为限制
-/
def check_9967c2792ecc_13 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "在公共场地和道路上晾晒农作物及秸秆"⟩
theorem rule_9967c2792ecc_13 (e : Evidence) :
    review check_9967c2792ecc_13 e = .conflict ↔ conflictFacts check_9967c2792ecc_13 e :=
  conflict_iff check_9967c2792ecc_13 e
example : tests check_9967c2792ecc_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第二十条（节选）　未经批准不得占用城市道路。
须事先取得批准
-/
def check_9967c2792ecc_20 : Rule := ⟨.prior .approval, "未经批准", "未经批准", "占用城市道路"⟩
theorem rule_9967c2792ecc_20 (e : Evidence) :
    review check_9967c2792ecc_20 e = .conflict ↔ conflictFacts check_9967c2792ecc_20 e :=
  conflict_iff check_9967c2792ecc_20 e
example : tests check_9967c2792ecc_20 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第三十条（节选）　禁止向花坛、绿化带、收水井、河道及沿岸丢弃、倾倒废弃物。
直接禁止行为
-/
def check_9967c2792ecc_30 : Rule := ⟨.direct, "", "", "向花坛、绿化带、收水井、河道及沿岸丢弃、倾倒废弃物"⟩
theorem rule_9967c2792ecc_30 (e : Evidence) :
    review check_9967c2792ecc_30 e = .conflict ↔ conflictFacts check_9967c2792ecc_30 e :=
  conflict_iff check_9967c2792ecc_30 e
example : tests check_9967c2792ecc_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第七条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_9eefe054f758_7 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_9eefe054f758_7 (e : Evidence) :
    review check_9eefe054f758_7 e = .conflict ↔ conflictFacts check_9eefe054f758_7 e :=
  conflict_iff check_9eefe054f758_7 e
example : tests check_9eefe054f758_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第十三条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶、枯草等产生烟尘污染的物质。
直接禁止行为
-/
def check_9eefe054f758_13 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶、枯草等产生烟尘污染的物质"⟩
theorem rule_9eefe054f758_13 (e : Evidence) :
    review check_9eefe054f758_13 e = .conflict ↔ conflictFacts check_9eefe054f758_13 e :=
  conflict_iff check_9eefe054f758_13 e
example : tests check_9eefe054f758_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第十四条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧电子废弃物、沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_9eefe054f758_14 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧电子废弃物、沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_9eefe054f758_14 (e : Evidence) :
    review check_9eefe054f758_14 e = .conflict ↔ conflictFacts check_9eefe054f758_14 e :=
  conflict_iff check_9eefe054f758_14 e
example : tests check_9eefe054f758_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第八条（节选）　生态环境信用评价，不得收取费用。
直接禁止行为
-/
def check_30e576357e9a_8 : Rule := ⟨.direct, "生态环境信用评价，", "", "收取费用"⟩
theorem rule_30e576357e9a_8 (e : Evidence) :
    review check_30e576357e9a_8 e = .conflict ↔ conflictFacts check_30e576357e9a_8 e :=
  conflict_iff check_30e576357e9a_8 e
example : tests check_30e576357e9a_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第二十条（节选）　禁止销售国家明令淘汰、已经报废、不符合安全技术规范和相关标准的电梯部件。
直接禁止行为
-/
def check_3c3275fb22f5_20 : Rule := ⟨.direct, "", "", "销售国家明令淘汰、已经报废、不符合安全技术规范和相关标准的电梯部件"⟩
theorem rule_3c3275fb22f5_20 (e : Evidence) :
    review check_3c3275fb22f5_20 e = .conflict ↔ conflictFacts check_3c3275fb22f5_20 e :=
  conflict_iff check_3c3275fb22f5_20 e
example : tests check_3c3275fb22f5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第三十四条（节选）　禁止伪造、变造或者使用伪造、变造的电梯相关许可证书、检验检测报告和安全评估结论。
直接禁止行为
-/
def check_3c3275fb22f5_34 : Rule := ⟨.direct, "", "", "伪造、变造或者使用伪造、变造的电梯相关许可证书、检验检测报告和安全评估结论"⟩
theorem rule_3c3275fb22f5_34 (e : Evidence) :
    review check_3c3275fb22f5_34 e = .conflict ↔ conflictFacts check_3c3275fb22f5_34 e :=
  conflict_iff check_3c3275fb22f5_34 e
example : tests check_3c3275fb22f5_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第二十五条（节选）　严禁新增农业灌溉机井。
直接禁止行为
-/
def check_3c866d3e024b_25 : Rule := ⟨.direct, "", "", "新增农业灌溉机井"⟩
theorem rule_3c866d3e024b_25 (e : Evidence) :
    review check_3c866d3e024b_25 e = .conflict ↔ conflictFacts check_3c866d3e024b_25 e :=
  conflict_iff check_3c866d3e024b_25 e
example : tests check_3c866d3e024b_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第三十二条（节选）　禁止新建以深层地下水为主要原料的生产项目。
直接禁止行为
-/
def check_3c866d3e024b_32 : Rule := ⟨.direct, "", "", "新建以深层地下水为主要原料的生产项目"⟩
theorem rule_3c866d3e024b_32 (e : Evidence) :
    review check_3c866d3e024b_32 e = .conflict ↔ conflictFacts check_3c866d3e024b_32 e :=
  conflict_iff check_3c866d3e024b_32 e
example : tests check_3c866d3e024b_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第三十六条（节选）　全面推广使用节水型器具，禁止生产、销售不符合节水标准的用水器具。
直接禁止行为
-/
def check_3c866d3e024b_36 : Rule := ⟨.direct, "全面推广使用节水型器具，", "", "生产、销售不符合节水标准的用水器具"⟩
theorem rule_3c866d3e024b_36 (e : Evidence) :
    review check_3c866d3e024b_36 e = .conflict ↔ conflictFacts check_3c866d3e024b_36 e :=
  conflict_iff check_3c866d3e024b_36 e
example : tests check_3c866d3e024b_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第二十二条（节选）　禁止在自然保护区及入湖引水河道设置排污口。
直接禁止行为
-/
def check_d15d64d8fec7_22 : Rule := ⟨.direct, "", "", "在自然保护区及入湖引水河道设置排污口"⟩
theorem rule_d15d64d8fec7_22 (e : Evidence) :
    review check_d15d64d8fec7_22 e = .conflict ↔ conflictFacts check_d15d64d8fec7_22 e :=
  conflict_iff check_d15d64d8fec7_22 e
example : tests check_d15d64d8fec7_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
