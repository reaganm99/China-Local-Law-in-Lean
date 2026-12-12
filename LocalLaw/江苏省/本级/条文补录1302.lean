import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第十一条（节选）　邮政企业不得将规划要求配套建设的邮政普遍服务设施改作他用。
直接禁止行为
-/
def check_9bfbcb0f3f29_11 : Rule := ⟨.direct, "邮政企业", "", "将规划要求配套建设的邮政普遍服务设施改作他用"⟩
theorem rule_9bfbcb0f3f29_11 (e : Evidence) :
    review check_9bfbcb0f3f29_11 e = .conflict ↔ conflictFacts check_9bfbcb0f3f29_11 e :=
  conflict_iff check_9bfbcb0f3f29_11 e
example : tests check_9bfbcb0f3f29_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第二十六条（节选）　禁止无排污许可证或者违反排污许可证的规定排放水污染物。
直接禁止行为
-/
def check_d9f6219c5c9a_26 : Rule := ⟨.direct, "", "", "无排污许可证或者违反排污许可证的规定排放水污染物"⟩
theorem rule_d9f6219c5c9a_26 (e : Evidence) :
    review check_d9f6219c5c9a_26 e = .conflict ↔ conflictFacts check_d9f6219c5c9a_26 e :=
  conflict_iff check_d9f6219c5c9a_26 e
example : tests check_d9f6219c5c9a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第十七条（节选）　禁止以船体外板为液货舱周界（包括单舷单底、双舷单底、单舷双底）的载运散装液体危险货物船舶在本省长江水域停泊和作业。
直接禁止行为
-/
def check_f7c43b52ef60_17 : Rule := ⟨.direct, "", "", "以船体外板为液货舱周界（包括单舷单底、双舷单底、单舷双底）的载运散装液体危险货物船舶在本省长江水域停泊和作业"⟩
theorem rule_f7c43b52ef60_17 (e : Evidence) :
    review check_f7c43b52ef60_17 e = .conflict ↔ conflictFacts check_f7c43b52ef60_17 e :=
  conflict_iff check_f7c43b52ef60_17 e
example : tests check_f7c43b52ef60_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十一条（节选）　禁止国际航线船舶排放不符合规定的船舶压载水。
直接禁止行为
-/
def check_f7c43b52ef60_21 : Rule := ⟨.direct, "", "", "国际航线船舶排放不符合规定的船舶压载水"⟩
theorem rule_f7c43b52ef60_21 (e : Evidence) :
    review check_f7c43b52ef60_21 e = .conflict ↔ conflictFacts check_f7c43b52ef60_21 e :=
  conflict_iff check_f7c43b52ef60_21 e
example : tests check_f7c43b52ef60_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十六条（节选）　船舶污染物的送交、接收、转运、处置单位注册和使用信息系统，不得弄虚作假。
直接禁止行为
-/
def check_f7c43b52ef60_26 : Rule := ⟨.direct, "船舶污染物的送交、接收、转运、处置单位注册和使用信息系统，", "", "弄虚作假"⟩
theorem rule_f7c43b52ef60_26 (e : Evidence) :
    review check_f7c43b52ef60_26 e = .conflict ↔ conflictFacts check_f7c43b52ef60_26 e :=
  conflict_iff check_f7c43b52ef60_26 e
example : tests check_f7c43b52ef60_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十八条（节选）　码头、装卸站、水上服务区等不得拒绝或者拖延接收船舶污染物。
直接禁止行为
-/
def check_f7c43b52ef60_28 : Rule := ⟨.direct, "码头、装卸站、水上服务区等", "", "拒绝或者拖延接收船舶污染物"⟩
theorem rule_f7c43b52ef60_28 (e : Evidence) :
    review check_f7c43b52ef60_28 e = .conflict ↔ conflictFacts check_f7c43b52ef60_28 e :=
  conflict_iff check_f7c43b52ef60_28 e
example : tests check_f7c43b52ef60_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三十五条（节选）　载运易散发有毒有害气体的货物的船舶，不得使用开舱通风的方式替代船舶洗舱。
直接禁止行为
-/
def check_f7c43b52ef60_35 : Rule := ⟨.direct, "载运易散发有毒有害气体的货物的船舶，", "", "使用开舱通风的方式替代船舶洗舱"⟩
theorem rule_f7c43b52ef60_35 (e : Evidence) :
    review check_f7c43b52ef60_35 e = .conflict ↔ conflictFacts check_f7c43b52ef60_35 e :=
  conflict_iff check_f7c43b52ef60_35 e
example : tests check_f7c43b52ef60_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第二十五条（节选）　工会工作人员不得担任用人单位的协商代表。
直接禁止行为
-/
def check_7456336c1af2_25 : Rule := ⟨.direct, "工会工作人员", "", "担任用人单位的协商代表"⟩
theorem rule_7456336c1af2_25 (e : Evidence) :
    review check_7456336c1af2_25 e = .conflict ↔ conflictFacts check_7456336c1af2_25 e :=
  conflict_iff check_7456336c1af2_25 e
example : tests check_7456336c1af2_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第十九条（节选）　执收单位执收非税收入所需费用纳入本部门财政预算，不得在其执收的非税收入中坐支。
直接禁止行为
-/
def check_77baf3d05e85_19 : Rule := ⟨.direct, "执收单位执收非税收入所需费用纳入本部门财政预算，", "", "在其执收的非税收入中坐支"⟩
theorem rule_77baf3d05e85_19 (e : Evidence) :
    review check_77baf3d05e85_19 e = .conflict ↔ conflictFacts check_77baf3d05e85_19 e :=
  conflict_iff check_77baf3d05e85_19 e
example : tests check_77baf3d05e85_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第二十三条（节选）　任何单位不得擅自设立、变更、撤销非税收入汇缴零余额账户。
擅自行为限制
-/
def check_77baf3d05e85_23 : Rule := ⟨.unilateral, "任何单位", "擅自", "设立、变更、撤销非税收入汇缴零余额账户"⟩
theorem rule_77baf3d05e85_23 (e : Evidence) :
    review check_77baf3d05e85_23 e = .conflict ↔ conflictFacts check_77baf3d05e85_23 e :=
  conflict_iff check_77baf3d05e85_23 e
example : tests check_77baf3d05e85_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第二十四条（节选）　执收单位不得以任何形式将非税收入直接缴付上级主管部门或者拨付下级单位。
直接禁止行为
-/
def check_77baf3d05e85_24 : Rule := ⟨.direct, "执收单位", "", "以任何形式将非税收入直接缴付上级主管部门或者拨付下级单位"⟩
theorem rule_77baf3d05e85_24 (e : Evidence) :
    review check_77baf3d05e85_24 e = .conflict ↔ conflictFacts check_77baf3d05e85_24 e :=
  conflict_iff check_77baf3d05e85_24 e
example : tests check_77baf3d05e85_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第二十五条（节选）　严禁在山林中进行燃放鞭炮、烟火等有碍安全的活动。
直接禁止行为
-/
def check_2f536304f663_25 : Rule := ⟨.direct, "", "", "在山林中进行燃放鞭炮、烟火等有碍安全的活动"⟩
theorem rule_2f536304f663_25 (e : Evidence) :
    review check_2f536304f663_25 e = .conflict ↔ conflictFacts check_2f536304f663_25 e :=
  conflict_iff check_2f536304f663_25 e
example : tests check_2f536304f663_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二十条（节选）　高速公路两侧建筑物、构筑物的垂直投影不得在高速公路建筑控制区范围内。
直接禁止行为
-/
def check_c88e4faede7c_20 : Rule := ⟨.direct, "高速公路两侧建筑物、构筑物的垂直投影", "", "在高速公路建筑控制区范围内"⟩
theorem rule_c88e4faede7c_20 (e : Evidence) :
    review check_c88e4faede7c_20 e = .conflict ↔ conflictFacts check_c88e4faede7c_20 e :=
  conflict_iff check_c88e4faede7c_20 e
example : tests check_c88e4faede7c_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第十五条（节选）　示范区支持发展科技含量高、资源消耗低、环境污染少的产业项目，禁止发展高能耗、高污染和高环境风险的产业项目。
直接禁止行为
-/
def check_b469cd6bb122_15 : Rule := ⟨.direct, "示范区支持发展科技含量高、资源消耗低、环境污染少的产业项目，", "", "发展高能耗、高污染和高环境风险的产业项目"⟩
theorem rule_b469cd6bb122_15 (e : Evidence) :
    review check_b469cd6bb122_15 e = .conflict ↔ conflictFacts check_b469cd6bb122_15 e :=
  conflict_iff check_b469cd6bb122_15 e
example : tests check_b469cd6bb122_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
