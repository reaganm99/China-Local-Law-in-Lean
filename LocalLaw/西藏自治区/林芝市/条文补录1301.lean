import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第十三条（节选）　厨房、卫生间、阳台、地下储藏室、车库等非居住空间，不得出租供人员居住。
直接禁止行为
-/
def check_f4fe4f2bf951_13 : Rule := ⟨.direct, "厨房、卫生间、阳台、地下储藏室、车库等非居住空间，", "", "出租供人员居住"⟩
theorem rule_f4fe4f2bf951_13 (e : Evidence) :
    review check_f4fe4f2bf951_13 e = .conflict ↔ conflictFacts check_f4fe4f2bf951_13 e :=
  conflict_iff check_f4fe4f2bf951_13 e
example : tests check_f4fe4f2bf951_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第二十五条（节选）　禁止在出租房的公共门厅、疏散走道、楼梯间和安全出口等公共区域停放电动车或者为电动车（蓄电池）充电。
直接禁止行为
-/
def check_f4fe4f2bf951_25 : Rule := ⟨.direct, "", "", "在出租房的公共门厅、疏散走道、楼梯间和安全出口等公共区域停放电动车或者为电动车（蓄电池）充电"⟩
theorem rule_f4fe4f2bf951_25 (e : Evidence) :
    review check_f4fe4f2bf951_25 e = .conflict ↔ conflictFacts check_f4fe4f2bf951_25 e :=
  conflict_iff check_f4fe4f2bf951_25 e
example : tests check_f4fe4f2bf951_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第四十条（节选）　经验收合格的环境卫生设施不得改变其使用性质。
直接禁止行为
-/
def check_c6fdfacb15a4_40 : Rule := ⟨.direct, "经验收合格的环境卫生设施", "", "改变其使用性质"⟩
theorem rule_c6fdfacb15a4_40 (e : Evidence) :
    review check_c6fdfacb15a4_40 e = .conflict ↔ conflictFacts check_c6fdfacb15a4_40 e :=
  conflict_iff check_c6fdfacb15a4_40 e
example : tests check_c6fdfacb15a4_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第二十一条（节选）　遵循公平交易原则，不得诱导、欺骗、强迫或者变相强迫消费者购买商品、接受服务。
直接禁止行为
-/
def check_1a0c1522651b_21 : Rule := ⟨.direct, "遵循公平交易原则，", "", "诱导、欺骗、强迫或者变相强迫消费者购买商品、接受服务"⟩
theorem rule_1a0c1522651b_21 (e : Evidence) :
    review check_1a0c1522651b_21 e = .conflict ↔ conflictFacts check_1a0c1522651b_21 e :=
  conflict_iff check_1a0c1522651b_21 e
example : tests check_1a0c1522651b_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第十七条（节选）　禁止擅自拆除、改（扩）建、迁移不可移动红色文化资源。
擅自行为限制
-/
def check_baf2b0814e43_17 : Rule := ⟨.unilateral, "", "擅自", "拆除、改（扩）建、迁移不可移动红色文化资源"⟩
theorem rule_baf2b0814e43_17 (e : Evidence) :
    review check_baf2b0814e43_17 e = .conflict ↔ conflictFacts check_baf2b0814e43_17 e :=
  conflict_iff check_baf2b0814e43_17 e
example : tests check_baf2b0814e43_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第二十二条（节选）　禁止在雅鲁藏布江流域投放外来物种或者其他非本地物种种质资源。
直接禁止行为
-/
def check_bca12989c8dc_22 : Rule := ⟨.direct, "", "", "在雅鲁藏布江流域投放外来物种或者其他非本地物种种质资源"⟩
theorem rule_bca12989c8dc_22 (e : Evidence) :
    review check_bca12989c8dc_22 e = .conflict ↔ conflictFacts check_bca12989c8dc_22 e :=
  conflict_iff check_bca12989c8dc_22 e
example : tests check_bca12989c8dc_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第二十三条（节选）　禁止在禁渔区、禁渔期进行捕捞。
直接禁止行为
-/
def check_bca12989c8dc_23 : Rule := ⟨.direct, "", "", "在禁渔区、禁渔期进行捕捞"⟩
theorem rule_bca12989c8dc_23 (e : Evidence) :
    review check_bca12989c8dc_23 e = .conflict ↔ conflictFacts check_bca12989c8dc_23 e :=
  conflict_iff check_bca12989c8dc_23 e
example : tests check_bca12989c8dc_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第二十四条（节选）　禁止在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动。
直接禁止行为
-/
def check_bca12989c8dc_24 : Rule := ⟨.direct, "", "", "在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动"⟩
theorem rule_bca12989c8dc_24 (e : Evidence) :
    review check_bca12989c8dc_24 e = .conflict ↔ conflictFacts check_bca12989c8dc_24 e :=
  conflict_iff check_bca12989c8dc_24 e
example : tests check_bca12989c8dc_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第二十六条（节选）　禁止擅自开垦、占用林地、草地或者改变其用途。
擅自行为限制
-/
def check_bca12989c8dc_26 : Rule := ⟨.unilateral, "", "擅自", "开垦、占用林地、草地或者改变其用途"⟩
theorem rule_bca12989c8dc_26 (e : Evidence) :
    review check_bca12989c8dc_26 e = .conflict ↔ conflictFacts check_bca12989c8dc_26 e :=
  conflict_iff check_bca12989c8dc_26 e
example : tests check_bca12989c8dc_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第三十六条（节选）　禁止在雅鲁藏布江干流、支流水域及其最高水位线以下的滩地和岸坡倾倒、堆放、贮存固体废物。
直接禁止行为
-/
def check_bca12989c8dc_36 : Rule := ⟨.direct, "", "", "在雅鲁藏布江干流、支流水域及其最高水位线以下的滩地和岸坡倾倒、堆放、贮存固体废物"⟩
theorem rule_bca12989c8dc_36 (e : Evidence) :
    review check_bca12989c8dc_36 e = .conflict ↔ conflictFacts check_bca12989c8dc_36 e :=
  conflict_iff check_bca12989c8dc_36 e
example : tests check_bca12989c8dc_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
