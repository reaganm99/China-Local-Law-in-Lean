import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第二十一条（节选）　禁止毁损、隐匿、伪造、涂改地下水监测原始数据资料。
直接禁止行为
-/
def check_dbaa281283b3_21 : Rule := ⟨.direct, "", "", "毁损、隐匿、伪造、涂改地下水监测原始数据资料"⟩
theorem rule_dbaa281283b3_21 (e : Evidence) :
    review check_dbaa281283b3_21 e = .conflict ↔ conflictFacts check_dbaa281283b3_21 e :=
  conflict_iff check_dbaa281283b3_21 e
example : tests check_dbaa281283b3_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第二十五条（节选）　禁止在城市水域内设置定置渔网、渔箱等。
直接禁止行为
-/
def check_c9df224107f8_25 : Rule := ⟨.direct, "", "", "在城市水域内设置定置渔网、渔箱等"⟩
theorem rule_c9df224107f8_25 (e : Evidence) :
    review check_c9df224107f8_25 e = .conflict ↔ conflictFacts check_c9df224107f8_25 e :=
  conflict_iff check_c9df224107f8_25 e
example : tests check_c9df224107f8_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第十九条（节选）　禁燃区内，禁止销售和燃用国家规定的高污染燃料；
直接禁止行为
-/
def check_1b642e31db52_19 : Rule := ⟨.direct, "禁燃区内，", "", "销售和燃用国家规定的高污染燃料"⟩
theorem rule_1b642e31db52_19 (e : Evidence) :
    review check_1b642e31db52_19 e = .conflict ↔ conflictFacts check_1b642e31db52_19 e :=
  conflict_iff check_1b642e31db52_19 e
example : tests check_1b642e31db52_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第二十条（节选）　在集中供热管网覆盖区域内，禁止新建、扩建分散燃煤供热锅炉。
直接禁止行为
-/
def check_1b642e31db52_20 : Rule := ⟨.direct, "在集中供热管网覆盖区域内，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_1b642e31db52_20 (e : Evidence) :
    review check_1b642e31db52_20 e = .conflict ↔ conflictFacts check_1b642e31db52_20 e :=
  conflict_iff check_1b642e31db52_20 e
example : tests check_1b642e31db52_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第二十三条（节选）　在本市行政区域内，禁止生产、进口、销售和使用挥发性有机物含量不符合质量标准或者要求的原辅材料和产品。
直接禁止行为
-/
def check_1b642e31db52_23 : Rule := ⟨.direct, "在本市行政区域内，", "", "生产、进口、销售和使用挥发性有机物含量不符合质量标准或者要求的原辅材料和产品"⟩
theorem rule_1b642e31db52_23 (e : Evidence) :
    review check_1b642e31db52_23 e = .conflict ↔ conflictFacts check_1b642e31db52_23 e :=
  conflict_iff check_1b642e31db52_23 e
example : tests check_1b642e31db52_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第三十三条（节选）　禁止在人口集中地区、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆。
直接禁止行为
-/
def check_1b642e31db52_33 : Rule := ⟨.direct, "", "", "在人口集中地区、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆"⟩
theorem rule_1b642e31db52_33 (e : Evidence) :
    review check_1b642e31db52_33 e = .conflict ↔ conflictFacts check_1b642e31db52_33 e :=
  conflict_iff check_1b642e31db52_33 e
example : tests check_1b642e31db52_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第三十五条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_1b642e31db52_35 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_1b642e31db52_35 (e : Evidence) :
    review check_1b642e31db52_35 e = .conflict ↔ conflictFacts check_1b642e31db52_35 e :=
  conflict_iff check_1b642e31db52_35 e
example : tests check_1b642e31db52_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十四条（节选）　禁止将餐厨废弃物等产生的再生油及其他产品用于食品加工。
直接禁止行为
-/
def check_815670e9a2aa_14 : Rule := ⟨.direct, "", "", "将餐厨废弃物等产生的再生油及其他产品用于食品加工"⟩
theorem rule_815670e9a2aa_14 (e : Evidence) :
    review check_815670e9a2aa_14 e = .conflict ↔ conflictFacts check_815670e9a2aa_14 e :=
  conflict_iff check_815670e9a2aa_14 e
example : tests check_815670e9a2aa_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十六条（节选）　禁止将报废机动车、明令淘汰的机电设备等涉及公共安全的产品重新拼装或者翻新出售。
直接禁止行为
-/
def check_815670e9a2aa_16 : Rule := ⟨.direct, "", "", "将报废机动车、明令淘汰的机电设备等涉及公共安全的产品重新拼装或者翻新出售"⟩
theorem rule_815670e9a2aa_16 (e : Evidence) :
    review check_815670e9a2aa_16 e = .conflict ↔ conflictFacts check_815670e9a2aa_16 e :=
  conflict_iff check_815670e9a2aa_16 e
example : tests check_815670e9a2aa_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十三条（节选）　禁止销售和使用国家明令停止使用的农药和其他农业投入品。
直接禁止行为
-/
def check_815670e9a2aa_23 : Rule := ⟨.direct, "", "", "销售和使用国家明令停止使用的农药和其他农业投入品"⟩
theorem rule_815670e9a2aa_23 (e : Evidence) :
    review check_815670e9a2aa_23 e = .conflict ↔ conflictFacts check_815670e9a2aa_23 e :=
  conflict_iff check_815670e9a2aa_23 e
example : tests check_815670e9a2aa_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十七条（节选）　施工单位不得擅自更改雨水控制与利用工程的规划设计。
擅自行为限制
-/
def check_815670e9a2aa_37 : Rule := ⟨.unilateral, "施工单位", "擅自", "更改雨水控制与利用工程的规划设计"⟩
theorem rule_815670e9a2aa_37 (e : Evidence) :
    review check_815670e9a2aa_37 e = .conflict ↔ conflictFacts check_815670e9a2aa_37 e :=
  conflict_iff check_815670e9a2aa_37 e
example : tests check_815670e9a2aa_37 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十八条（节选）　禁止雨水回用管道与生活饮用水给水系统和地下水等自备供水管道系统相接。
直接禁止行为
-/
def check_815670e9a2aa_38 : Rule := ⟨.direct, "", "", "雨水回用管道与生活饮用水给水系统和地下水等自备供水管道系统相接"⟩
theorem rule_815670e9a2aa_38 (e : Evidence) :
    review check_815670e9a2aa_38 e = .conflict ↔ conflictFacts check_815670e9a2aa_38 e :=
  conflict_iff check_815670e9a2aa_38 e
example : tests check_815670e9a2aa_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第八条（节选）　不得因所有制形式不同设置或者变相设置差别化市场准入条件。
直接禁止行为
-/
def check_ca5b4197d59e_8 : Rule := ⟨.direct, "", "", "因所有制形式不同设置或者变相设置差别化市场准入条件"⟩
theorem rule_ca5b4197d59e_8 (e : Evidence) :
    review check_ca5b4197d59e_8 e = .conflict ↔ conflictFacts check_ca5b4197d59e_8 e :=
  conflict_iff check_ca5b4197d59e_8 e
example : tests check_ca5b4197d59e_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
