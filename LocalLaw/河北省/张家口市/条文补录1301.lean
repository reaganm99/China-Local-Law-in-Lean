import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第十六条（节选）　禁止吸烟标识的制作以及张贴范围由市爱国卫生运动委员会统一规定。
直接禁止行为
-/
def check_f76cb9b8cb10_16 : Rule := ⟨.direct, "", "", "吸烟标识的制作以及张贴范围由市爱国卫生运动委员会统一规定"⟩
theorem rule_f76cb9b8cb10_16 (e : Evidence) :
    review check_f76cb9b8cb10_16 e = .conflict ↔ conflictFacts check_f76cb9b8cb10_16 e :=
  conflict_iff check_f76cb9b8cb10_16 e
example : tests check_f76cb9b8cb10_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第八条（节选）　在划定的超采区内，不得新增农业灌溉井和新增取用地下水量。
直接禁止行为
-/
def check_cbef9b900c60_8 : Rule := ⟨.direct, "在划定的超采区内，", "", "新增农业灌溉井和新增取用地下水量"⟩
theorem rule_cbef9b900c60_8 (e : Evidence) :
    review check_cbef9b900c60_8 e = .conflict ↔ conflictFacts check_cbef9b900c60_8 e :=
  conflict_iff check_cbef9b900c60_8 e
example : tests check_cbef9b900c60_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第十九条（节选）　城市临街新建的单位、小区不得建设实体围墙。
直接禁止行为
-/
def check_61063d1d4b35_19 : Rule := ⟨.direct, "城市临街新建的单位、小区", "", "建设实体围墙"⟩
theorem rule_61063d1d4b35_19 (e : Evidence) :
    review check_61063d1d4b35_19 e = .conflict ↔ conflictFacts check_61063d1d4b35_19 e :=
  conflict_iff check_61063d1d4b35_19 e
example : tests check_61063d1d4b35_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第三十三条（节选）　行政执法技术检查员根据法律、法规以及相关标准为安全生产行政执法监察提供专业性意见，但不得单独进行安全生产监督检查和生产安全事故调查。
直接禁止行为
-/
def check_6bddf5aebdfd_33 : Rule := ⟨.direct, "行政执法技术检查员根据法律、法规以及相关标准为安全生产行政执法监察提供专业性意见，但", "", "单独进行安全生产监督检查和生产安全事故调查"⟩
theorem rule_6bddf5aebdfd_33 (e : Evidence) :
    review check_6bddf5aebdfd_33 e = .conflict ↔ conflictFacts check_6bddf5aebdfd_33 e :=
  conflict_iff check_6bddf5aebdfd_33 e
example : tests check_6bddf5aebdfd_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第十条（节选）　在湿地的外围保护地带建设的项目，不得损害湿地内的环境质量。
直接禁止行为
-/
def check_9c9a72f5d49e_10 : Rule := ⟨.direct, "在湿地的外围保护地带建设的项目，", "", "损害湿地内的环境质量"⟩
theorem rule_9c9a72f5d49e_10 (e : Evidence) :
    review check_9c9a72f5d49e_10 e = .conflict ↔ conflictFacts check_9c9a72f5d49e_10 e :=
  conflict_iff check_9c9a72f5d49e_10 e
example : tests check_9c9a72f5d49e_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第十二条（节选）　城乡建设和发展不得擅自占用河道滩地。
擅自行为限制
-/
def check_2d43a677dec4_12 : Rule := ⟨.unilateral, "城乡建设和发展", "擅自", "占用河道滩地"⟩
theorem rule_2d43a677dec4_12 (e : Evidence) :
    review check_2d43a677dec4_12 e = .conflict ↔ conflictFacts check_2d43a677dec4_12 e :=
  conflict_iff check_2d43a677dec4_12 e
example : tests check_2d43a677dec4_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
