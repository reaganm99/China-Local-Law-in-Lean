import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第五十二条（节选）　提案人提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_f063caa8ad81_52 : Rule := ⟨"提案人提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_f063caa8ad81_52 (e : Evidence) :
    review check_f063caa8ad81_52 e = .met ↔ fulfilled check_f063caa8ad81_52 e :=
  met_iff check_f063caa8ad81_52 e
example : tests check_f063caa8ad81_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第五十七条（节选）　地方性法规通过后，有关法规实施机关应当起草法规实施工作方案，明确责任主体、工作任务、完成时限等内容，并征求法制委员会、有关专门委员会、常务委员会工作机构和有关部门、单位的意见，
并列行为核对
-/
def check_f063caa8ad81_57 : Rule := ⟨"地方性法规通过后，有关法规实施机关", "起草法规实施工作方案，明确责任主体、工作任务、完成时限等内容", .none, "征求法制委员会、有关专门委员会、常务委员会工作机构和有关部门、单位的意见"⟩
theorem rule_f063caa8ad81_57 (e : Evidence) :
    review check_f063caa8ad81_57 e = .met ↔ fulfilled check_f063caa8ad81_57 e :=
  met_iff check_f063caa8ad81_57 e
example : tests check_f063caa8ad81_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第十条（节选）　编制年度城建计划应当征求交通运输主管部门意见，并按照公共交通专项规划要求将公共交通设施建设项目纳入其中。
并列行为核对
-/
def check_80299e21f8eb_10 : Rule := ⟨"编制年度城建计划", "征求交通运输主管部门意见", .none, "按照公共交通专项规划要求将公共交通设施建设项目纳入其中"⟩
theorem rule_80299e21f8eb_10 (e : Evidence) :
    review check_80299e21f8eb_10 e = .met ↔ fulfilled check_80299e21f8eb_10 e :=
  met_iff check_80299e21f8eb_10 e
example : tests check_80299e21f8eb_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第七条（节选）　市、县（市）商务行政主管部门应当会同本级规划行政主管部门，组织编制本行政区域商业网点专项规划，报本级人民政府批准后公布，并报本级人民代表大会常务委员会备案。
并列行为核对
-/
def check_0b16ab7dc0c1_7 : Rule := ⟨"市、县（市）商务行政主管部门", "会同本级规划行政主管部门，组织编制本行政区域商业网点专项规划，报本级人民政府批准后公布", .none, "报本级人民代表大会常务委员会备案"⟩
theorem rule_0b16ab7dc0c1_7 (e : Evidence) :
    review check_0b16ab7dc0c1_7 e = .met ↔ fulfilled check_0b16ab7dc0c1_7 e :=
  met_iff check_0b16ab7dc0c1_7 e
example : tests check_0b16ab7dc0c1_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第七条（节选）　市、县（市、区）城镇排水与污水处理主管部门（以下简称城镇排水主管部门）应当会同有关部门，组织编制城镇排水与污水处理规划（以下简称城镇排水规划），报本级人民政府批准后组织实施，并报上一级城镇排水主管部门备案。
并列行为核对
-/
def check_81ad4ce469b3_7 : Rule := ⟨"市、县（市、区）城镇排水与污水处理主管部门（以下简称城镇排水主管部门）", "会同有关部门，组织编制城镇排水与污水处理规划（以下简称城镇排水规划），报本级人民政府批准后组织实施", .none, "报上一级城镇排水主管部门备案"⟩
theorem rule_81ad4ce469b3_7 (e : Evidence) :
    review check_81ad4ce469b3_7 e = .met ↔ fulfilled check_81ad4ce469b3_7 e :=
  met_iff check_81ad4ce469b3_7 e
example : tests check_81ad4ce469b3_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第六条（节选）　市、县（市、区）人民政府应当将房屋安全管理经费纳入本级财政预算，保证房屋安全管理及应急处置等工作的需要，并对低收入等特殊困难家庭房屋的安全鉴定、危险房屋治理等提供适当补助。
并列行为核对
-/
def check_706422380809_6 : Rule := ⟨"市、县（市、区）人民政府", "将房屋安全管理经费纳入本级财政预算，保证房屋安全管理及应急处置等工作的需要", .none, "对低收入等特殊困难家庭房屋的安全鉴定、危险房屋治理等提供适当补助"⟩
theorem rule_706422380809_6 (e : Evidence) :
    review check_706422380809_6 e = .met ↔ fulfilled check_706422380809_6 e :=
  met_iff check_706422380809_6 e
example : tests check_706422380809_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
