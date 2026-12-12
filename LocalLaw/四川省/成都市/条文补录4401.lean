import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十四条（节选）　历史文化街区的建议名录，由市规划主管部门会同市文化、房产主管部门研究提出，并征求所在地区（市）县人民政府、社会公众的意见，经专家咨询委员会评议后报市人民政府批准、公布。
会同分工核对
-/
def check_25e98c4a04dc_14 : Rule := ⟨"历史文化街区的建议名录，", "市规划主管部门", .assignment, .joint, "市文化、房产主管部门", "研究提出，并征求所在地区（市）县人民政府、社会公众的意见，经专家咨询委员会评议后报市人民政府批准、公布"⟩
theorem rule_25e98c4a04dc_14 (e : Evidence) :
    review check_25e98c4a04dc_14 e = outcome .assignment (e check_25e98c4a04dc_14).performed ∧
      outcome .assignment (e check_25e98c4a04dc_14).performed ≠ .pending ↔
    corresponds check_25e98c4a04dc_14 e ∧ outcome .assignment (e check_25e98c4a04dc_14).performed ≠ .pending :=
  review_iff check_25e98c4a04dc_14 e
example : tests check_25e98c4a04dc_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十八条（节选）　市级专项规划、市辖区和市人民政府确定的特定区域的专项规划确需修改的，由市级相关行政主管部门会同市城乡规划主管部门进行论证、编制修改方案。
会同分工核对
-/
def check_e8fa2328d344_28 : Rule := ⟨"市级专项规划、市辖区和市人民政府确定的特定区域的专项规划确需修改的，", "市级相关行政主管部门", .assignment, .joint, "市城乡规划主管部门", "进行论证、编制修改方案"⟩
theorem rule_e8fa2328d344_28 (e : Evidence) :
    review check_e8fa2328d344_28 e = outcome .assignment (e check_e8fa2328d344_28).performed ∧
      outcome .assignment (e check_e8fa2328d344_28).performed ≠ .pending ↔
    corresponds check_e8fa2328d344_28 e ∧ outcome .assignment (e check_e8fa2328d344_28).performed ≠ .pending :=
  review_iff check_e8fa2328d344_28 e
example : tests check_e8fa2328d344_28 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第七十九条（节选）　违法建设引发或者可能引发突发事件的，城乡规划主管部门应当会同相关部门，采取应急或者临时措施，强行制止违法建设，消除违法结果。
会同办理义务核对
-/
def check_e8fa2328d344_79 : Rule := ⟨"违法建设引发或者可能引发突发事件的，", "城乡规划主管部门", .duty, .joint, "相关部门", "采取应急或者临时措施，强行制止违法建设，消除违法结果"⟩
theorem rule_e8fa2328d344_79 (e : Evidence) :
    review check_e8fa2328d344_79 e = outcome .duty (e check_e8fa2328d344_79).performed ∧
      outcome .duty (e check_e8fa2328d344_79).performed ≠ .pending ↔
    corresponds check_e8fa2328d344_79 e ∧ outcome .duty (e check_e8fa2328d344_79).performed ≠ .pending :=
  review_iff check_e8fa2328d344_79 e
example : tests check_e8fa2328d344_79 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第三十七条（节选）　存在其他地下市政设施时，由排水主管部门会同有关市政设施主管部门，根据相关规定确定合理的安全防护范围，并纳入市政设施安全保护统筹管理。
会同分工核对
-/
def check_c61c57343173_37 : Rule := ⟨"存在其他地下市政设施时，", "排水主管部门", .assignment, .joint, "有关市政设施主管部门", "根据相关规定确定合理的安全防护范围，并纳入市政设施安全保护统筹管理"⟩
theorem rule_c61c57343173_37 (e : Evidence) :
    review check_c61c57343173_37 e = outcome .assignment (e check_c61c57343173_37).performed ∧
      outcome .assignment (e check_c61c57343173_37).performed ≠ .pending ↔
    corresponds check_c61c57343173_37 e ∧ outcome .assignment (e check_c61c57343173_37).performed ≠ .pending :=
  review_iff check_c61c57343173_37 e
example : tests check_c61c57343173_37 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第十二条（节选）　发展改革和经信主管部门应当会同相关部门，严格执行国家综合性产业目录，淘汰严重污染大气环境的工艺、设备和产品。
会同办理义务核对
-/
def check_e5d34c41c2db_12 : Rule := ⟨"", "发展改革和经信主管部门", .duty, .joint, "相关部门", "严格执行国家综合性产业目录，淘汰严重污染大气环境的工艺、设备和产品"⟩
theorem rule_e5d34c41c2db_12 (e : Evidence) :
    review check_e5d34c41c2db_12 e = outcome .duty (e check_e5d34c41c2db_12).performed ∧
      outcome .duty (e check_e5d34c41c2db_12).performed ≠ .pending ↔
    corresponds check_e5d34c41c2db_12 e ∧ outcome .duty (e check_e5d34c41c2db_12).performed ≠ .pending :=
  review_iff check_e5d34c41c2db_12 e
example : tests check_e5d34c41c2db_12 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
