import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第二十三条（节选）　禁止在小区楼道、楼顶、房顶、绿化带等公共区域以及单位集体宿舍、开放式阳台、城市绿地饲养犬只。
直接禁止行为
-/
def check_771c48d5516c_23 : Rule := ⟨.direct, "", "", "在小区楼道、楼顶、房顶、绿化带等公共区域以及单位集体宿舍、开放式阳台、城市绿地饲养犬只"⟩
theorem rule_771c48d5516c_23 (e : Evidence) :
    review check_771c48d5516c_23 e = .conflict ↔ conflictFacts check_771c48d5516c_23 e :=
  conflict_iff check_771c48d5516c_23 e
example : tests check_771c48d5516c_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第十八条（节选）　在保护区内航行、停泊和作业的船舶，不得违反海洋环境保护法律法规的规定排放污染物、废弃物、压载水、船舶垃圾和其他有害物质。
直接禁止行为
-/
def check_8ea69aa23dd1_18 : Rule := ⟨.direct, "在保护区内航行、停泊和作业的船舶，", "", "违反海洋环境保护法律法规的规定排放污染物、废弃物、压载水、船舶垃圾和其他有害物质"⟩
theorem rule_8ea69aa23dd1_18 (e : Evidence) :
    review check_8ea69aa23dd1_18 e = .conflict ↔ conflictFacts check_8ea69aa23dd1_18 e :=
  conflict_iff check_8ea69aa23dd1_18 e
example : tests check_8ea69aa23dd1_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第十六条（节选）　配套建设的居家养老服务用房不得擅自改变用途或者拆除。
擅自行为限制
-/
def check_85b183fcd6e9_16 : Rule := ⟨.unilateral, "配套建设的居家养老服务用房", "擅自", "改变用途或者拆除"⟩
theorem rule_85b183fcd6e9_16 (e : Evidence) :
    review check_85b183fcd6e9_16 e = .conflict ↔ conflictFacts check_85b183fcd6e9_16 e :=
  conflict_iff check_85b183fcd6e9_16 e
example : tests check_85b183fcd6e9_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第十二条（节选）　规划住宅用地外的现有住宅不得翻建、改建、扩建,危险房屋维护依照有关规定执行。
直接禁止行为
-/
def check_c9b5e131215f_12 : Rule := ⟨.direct, "规划住宅用地外的现有住宅", "", "翻建、改建、扩建,危险房屋维护依照有关规定执行"⟩
theorem rule_c9b5e131215f_12 (e : Evidence) :
    review check_c9b5e131215f_12 e = .conflict ↔ conflictFacts check_c9b5e131215f_12 e :=
  conflict_iff check_c9b5e131215f_12 e
example : tests check_c9b5e131215f_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第二十条（节选）　禁止随意丢弃垃圾。
直接禁止行为
-/
def check_c9b5e131215f_20 : Rule := ⟨.direct, "", "", "随意丢弃垃圾"⟩
theorem rule_c9b5e131215f_20 (e : Evidence) :
    review check_c9b5e131215f_20 e = .conflict ↔ conflictFacts check_c9b5e131215f_20 e :=
  conflict_iff check_c9b5e131215f_20 e
example : tests check_c9b5e131215f_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第二十二条（节选）　禁止销售、使用不符合国家标准的燃香,倡导使用环保燃香。
直接禁止行为
-/
def check_c9b5e131215f_22 : Rule := ⟨.direct, "", "", "销售、使用不符合国家标准的燃香,倡导使用环保燃香"⟩
theorem rule_c9b5e131215f_22 (e : Evidence) :
    review check_c9b5e131215f_22 e = .conflict ↔ conflictFacts check_c9b5e131215f_22 e :=
  conflict_iff check_c9b5e131215f_22 e
example : tests check_c9b5e131215f_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第十五条（节选）　禁止向港口水域排放船舶残油（油泥）和不符合排放要求的船舶含油污水。
直接禁止行为
-/
def check_490b523c692c_15 : Rule := ⟨.direct, "", "", "向港口水域排放船舶残油（油泥）和不符合排放要求的船舶含油污水"⟩
theorem rule_490b523c692c_15 (e : Evidence) :
    review check_490b523c692c_15 e = .conflict ↔ conflictFacts check_490b523c692c_15 e :=
  conflict_iff check_490b523c692c_15 e
example : tests check_490b523c692c_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第十七条（节选）　禁止船舶在港口内使用焚烧炉。
直接禁止行为
-/
def check_490b523c692c_17 : Rule := ⟨.direct, "", "", "船舶在港口内使用焚烧炉"⟩
theorem rule_490b523c692c_17 (e : Evidence) :
    review check_490b523c692c_17 e = .conflict ↔ conflictFacts check_490b523c692c_17 e :=
  conflict_iff check_490b523c692c_17 e
example : tests check_490b523c692c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第二十一条（节选）　船舶污染物产生单位不得将船舶污染物交由不具备相应接收能力的接收单位接收。
直接禁止行为
-/
def check_490b523c692c_21 : Rule := ⟨.direct, "船舶污染物产生单位", "", "将船舶污染物交由不具备相应接收能力的接收单位接收"⟩
theorem rule_490b523c692c_21 (e : Evidence) :
    review check_490b523c692c_21 e = .conflict ↔ conflictFacts check_490b523c692c_21 e :=
  conflict_iff check_490b523c692c_21 e
example : tests check_490b523c692c_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第十条（节选）　瓶装燃气经营者对其经营区域内具备安全用气条件的用户，不得以交通不便、配送困难等为由拒绝供气。
直接禁止行为
-/
def check_d280b65c46e7_10 : Rule := ⟨.direct, "瓶装燃气经营者对其经营区域内具备安全用气条件的用户，", "", "以交通不便、配送困难等为由拒绝供气"⟩
theorem rule_d280b65c46e7_10 (e : Evidence) :
    review check_d280b65c46e7_10 e = .conflict ↔ conflictFacts check_d280b65c46e7_10 e :=
  conflict_iff check_d280b65c46e7_10 e
example : tests check_d280b65c46e7_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第十三条（节选）　禁止利用车辆或者其他运输工具作为储存场所销售瓶装燃气。
直接禁止行为
-/
def check_d280b65c46e7_13 : Rule := ⟨.direct, "", "", "利用车辆或者其他运输工具作为储存场所销售瓶装燃气"⟩
theorem rule_d280b65c46e7_13 (e : Evidence) :
    review check_d280b65c46e7_13 e = .conflict ↔ conflictFacts check_d280b65c46e7_13 e :=
  conflict_iff check_d280b65c46e7_13 e
example : tests check_d280b65c46e7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
