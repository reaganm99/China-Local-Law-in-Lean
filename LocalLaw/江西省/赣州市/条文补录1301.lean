import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第五条（节选）　本市重点管理区内禁止饲养、出售烈性犬、大型犬；
直接禁止行为
-/
def check_49e04f2055dd_5 : Rule := ⟨.direct, "本市重点管理区内", "", "饲养、出售烈性犬、大型犬"⟩
theorem rule_49e04f2055dd_5 (e : Evidence) :
    review check_49e04f2055dd_5 e = .conflict ↔ conflictFacts check_49e04f2055dd_5 e :=
  conflict_iff check_49e04f2055dd_5 e
example : tests check_49e04f2055dd_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第三十条（节选）　禁止擅自在楼道、电梯、公交站台、公厕等城市建筑物、构筑物以及杆件、树木上张贴、刻画、书写小广告。
擅自行为限制
-/
def check_cbe634df6daf_30 : Rule := ⟨.unilateral, "", "擅自", "在楼道、电梯、公交站台、公厕等城市建筑物、构筑物以及杆件、树木上张贴、刻画、书写小广告"⟩
theorem rule_cbe634df6daf_30 (e : Evidence) :
    review check_cbe634df6daf_30 e = .conflict ↔ conflictFacts check_cbe634df6daf_30 e :=
  conflict_iff check_cbe634df6daf_30 e
example : tests check_cbe634df6daf_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第三十八条（节选）　禁止在城区焚烧垃圾以及沥青、油毡、橡胶、塑料、皮革等其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_cbe634df6daf_38 : Rule := ⟨.direct, "", "", "在城区焚烧垃圾以及沥青、油毡、橡胶、塑料、皮革等其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_cbe634df6daf_38 (e : Evidence) :
    review check_cbe634df6daf_38 e = .conflict ↔ conflictFacts check_cbe634df6daf_38 e :=
  conflict_iff check_cbe634df6daf_38 e
example : tests check_cbe634df6daf_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第四十条（节选）　空调器等电器室外机不得安装在建筑物内部的过道、楼梯、出口等公共通道上。
直接禁止行为
-/
def check_cbe634df6daf_40 : Rule := ⟨.direct, "空调器等电器室外机", "", "安装在建筑物内部的过道、楼梯、出口等公共通道上"⟩
theorem rule_cbe634df6daf_40 (e : Evidence) :
    review check_cbe634df6daf_40 e = .conflict ↔ conflictFacts check_cbe634df6daf_40 e :=
  conflict_iff check_cbe634df6daf_40 e
example : tests check_cbe634df6daf_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第四十七条（节选）　停放在临时停车泊位的车辆不得影响市容环境或者长期占用临时停车泊位。
直接禁止行为
-/
def check_cbe634df6daf_47 : Rule := ⟨.direct, "停放在临时停车泊位的车辆", "", "影响市容环境或者长期占用临时停车泊位"⟩
theorem rule_cbe634df6daf_47 (e : Evidence) :
    review check_cbe634df6daf_47 e = .conflict ↔ conflictFacts check_cbe634df6daf_47 e :=
  conflict_iff check_cbe634df6daf_47 e
example : tests check_cbe634df6daf_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第二十四条（节选）　禁止在城市道路上使用滑板、旱冰鞋、平衡车等滑行工具滑行。
直接禁止行为
-/
def check_ea365291c51e_24 : Rule := ⟨.direct, "", "", "在城市道路上使用滑板、旱冰鞋、平衡车等滑行工具滑行"⟩
theorem rule_ea365291c51e_24 (e : Evidence) :
    review check_ea365291c51e_24 e = .conflict ↔ conflictFacts check_ea365291c51e_24 e :=
  conflict_iff check_ea365291c51e_24 e
example : tests check_ea365291c51e_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第十条（节选）　禁止在二十五度以上的陡坡地开垦种植农作物或者全垦造林。
直接禁止行为
-/
def check_184970c0b804_10 : Rule := ⟨.direct, "", "", "在二十五度以上的陡坡地开垦种植农作物或者全垦造林"⟩
theorem rule_184970c0b804_10 (e : Evidence) :
    review check_184970c0b804_10 e = .conflict ↔ conflictFacts check_184970c0b804_10 e :=
  conflict_iff check_184970c0b804_10 e
example : tests check_184970c0b804_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第二十三条（节选）　跨行政区域的河流、湖泊、水库、输水渠道等，其上游地区不得影响下游地区的饮用水安全。
直接禁止行为
-/
def check_a65a7667c67c_23 : Rule := ⟨.direct, "跨行政区域的河流、湖泊、水库、输水渠道等，其上游地区", "", "影响下游地区的饮用水安全"⟩
theorem rule_a65a7667c67c_23 (e : Evidence) :
    review check_a65a7667c67c_23 e = .conflict ↔ conflictFacts check_a65a7667c67c_23 e :=
  conflict_iff check_a65a7667c67c_23 e
example : tests check_a65a7667c67c_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
