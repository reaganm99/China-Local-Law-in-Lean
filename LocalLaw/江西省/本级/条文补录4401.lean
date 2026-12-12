import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第四十六条（节选）　整改到期后，由省人民政府住房和城乡建设主管部门会同文化和旅游（文物）主管部门，组织专家进行审核。
会同分工核对
-/
def check_ec49ceb88006_46 : Rule := ⟨"整改到期后，", "省人民政府住房和城乡建设主管部门", .assignment, .joint, "文化和旅游（文物）主管部门", "组织专家进行审核"⟩
theorem rule_ec49ceb88006_46 (e : Evidence) :
    review check_ec49ceb88006_46 e = outcome .assignment (e check_ec49ceb88006_46).performed ∧
      outcome .assignment (e check_ec49ceb88006_46).performed ≠ .pending ↔
    corresponds check_ec49ceb88006_46 e ∧ outcome .assignment (e check_ec49ceb88006_46).performed ≠ .pending :=
  review_iff check_ec49ceb88006_46 e
example : tests check_ec49ceb88006_46 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第十四条（节选）　全国重点文物保护单位和省级文物保护单位的建设控制地带，经省人民政府批准，由省级文物主管部门会同住房和城乡建设主管部门划定并公布；
会同分工核对
-/
def check_bd47c9e6c64a_14 : Rule := ⟨"全国重点文物保护单位和省级文物保护单位的建设控制地带，经省人民政府批准，", "省级文物主管部门", .assignment, .joint, "住房和城乡建设主管部门", "划定并公布"⟩
theorem rule_bd47c9e6c64a_14 (e : Evidence) :
    review check_bd47c9e6c64a_14 e = outcome .assignment (e check_bd47c9e6c64a_14).performed ∧
      outcome .assignment (e check_bd47c9e6c64a_14).performed ≠ .pending ↔
    corresponds check_bd47c9e6c64a_14 e ∧ outcome .assignment (e check_bd47c9e6c64a_14).performed ≠ .pending :=
  review_iff check_bd47c9e6c64a_14 e
example : tests check_bd47c9e6c64a_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第三十八条（节选）　检测费的收费标准，由省渔业主管部门会同省财政、发展改革部门提出意见，报省人民政府审批。
会同分工核对
-/
def check_e4d6dc9cb056_38 : Rule := ⟨"检测费的收费标准，", "省渔业主管部门", .assignment, .joint, "省财政、发展改革部门", "提出意见，报省人民政府审批"⟩
theorem rule_e4d6dc9cb056_38 (e : Evidence) :
    review check_e4d6dc9cb056_38 e = outcome .assignment (e check_e4d6dc9cb056_38).performed ∧
      outcome .assignment (e check_e4d6dc9cb056_38).performed ≠ .pending ↔
    corresponds check_e4d6dc9cb056_38 e ∧ outcome .assignment (e check_e4d6dc9cb056_38).performed ≠ .pending :=
  review_iff check_e4d6dc9cb056_38 e
example : tests check_e4d6dc9cb056_38 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第十二条（节选）　水资源综合科学考察和调查评价，由县级以上人民政府水行政主管部门会同同级有关部门组织进行。
会同分工核对
-/
def check_a0bbe7789089_12 : Rule := ⟨"水资源综合科学考察和调查评价，", "县级以上人民政府水行政主管部门", .assignment, .joint, "同级有关部门", "组织进行"⟩
theorem rule_a0bbe7789089_12 (e : Evidence) :
    review check_a0bbe7789089_12 e = outcome .assignment (e check_a0bbe7789089_12).performed ∧
      outcome .assignment (e check_a0bbe7789089_12).performed ≠ .pending ↔
    corresponds check_a0bbe7789089_12 e ∧ outcome .assignment (e check_a0bbe7789089_12).performed ≠ .pending :=
  review_iff check_a0bbe7789089_12 e
example : tests check_a0bbe7789089_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第十四条（节选）　公民申请法律援助的经济困难标准，由省人民政府司法行政部门会同财政、民政等有关部门，根据本省经济发展状况、城乡居民收入状况和法律援助工作的需要等因素提出，报省人民政府确定后公布实施。
会同分工核对
-/
def check_95320414b178_14 : Rule := ⟨"公民申请法律援助的经济困难标准，", "省人民政府司法行政部门", .assignment, .joint, "财政、民政等有关部门", "根据本省经济发展状况、城乡居民收入状况和法律援助工作的需要等因素提出，报省人民政府确定后公布实施"⟩
theorem rule_95320414b178_14 (e : Evidence) :
    review check_95320414b178_14 e = outcome .assignment (e check_95320414b178_14).performed ∧
      outcome .assignment (e check_95320414b178_14).performed ≠ .pending ↔
    corresponds check_95320414b178_14 e ∧ outcome .assignment (e check_95320414b178_14).performed ≠ .pending :=
  review_iff check_95320414b178_14 e
example : tests check_95320414b178_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
