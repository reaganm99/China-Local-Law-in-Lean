import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第十二条（节选）　违反本条例第七条规定的，依照《娱乐场所管理条例》的规定处罚。
同版引条前件
-/
def check_444a3ba97230_12 : Rule :=
  ⟨⟨"444a3ba97230", 7, 0, 0⟩, "依照《娱乐场所管理条例》的规定处罚"⟩
theorem rule_444a3ba97230_12 (e : Evidence) :
    review check_444a3ba97230_12 e = .triggerMatched ↔
      e.basis = check_444a3ba97230_12.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_444a3ba97230_12.remainder = .yes :=
  trigger_iff check_444a3ba97230_12 e
example : tests check_444a3ba97230_12 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第五十二条（节选）　违反本办法第四十条规定，设计部门对未取得建设用地规划许可证和建设用地批准手续的建设项目进行设计的，或者有关单位对未取得建设工程规划许可证的建设项目进行施工、供水、供电的，由相关部门依照有关法律、法规的规定予以处罚。
同版引条前件
-/
def check_13dc0411ae5a_52 : Rule :=
  ⟨⟨"13dc0411ae5a", 40, 0, 0⟩, "设计部门对未取得建设用地规划许可证和建设用地批准手续的建设项目进行设计的，或者有关单位对未取得建设工程规划许可证的建设项目进行施工、供水、供电的，由相关部门依照有关法律、法规的规定予以处罚"⟩
theorem rule_13dc0411ae5a_52 (e : Evidence) :
    review check_13dc0411ae5a_52 e = .triggerMatched ↔
      e.basis = check_13dc0411ae5a_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_13dc0411ae5a_52.remainder = .yes :=
  trigger_iff check_13dc0411ae5a_52 e
example : tests check_13dc0411ae5a_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第四十五条（节选）　违反本条例第二十六条规定的，由省电信管理机构根据《建设工程质量管理条例》规定予以处罚。
同版引条前件
-/
def check_d7c453eee350_45 : Rule :=
  ⟨⟨"d7c453eee350", 26, 0, 0⟩, "由省电信管理机构根据《建设工程质量管理条例》规定予以处罚"⟩
theorem rule_d7c453eee350_45 (e : Evidence) :
    review check_d7c453eee350_45 e = .triggerMatched ↔
      e.basis = check_d7c453eee350_45.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d7c453eee350_45.remainder = .yes :=
  trigger_iff check_d7c453eee350_45 e
example : tests check_d7c453eee350_45 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第四十七条（节选）　违反本条例第三十二条第二款规定，单位和个人转让他人名下移动电话卡、无线上网卡的，由省电信管理机构没收移动电话卡、无线上网卡和违法所得。
同版引款前件
-/
def check_d7c453eee350_47 : Rule :=
  ⟨⟨"d7c453eee350", 32, 2, 0⟩, "单位和个人转让他人名下移动电话卡、无线上网卡的，由省电信管理机构没收移动电话卡、无线上网卡和违法所得"⟩
theorem rule_d7c453eee350_47 (e : Evidence) :
    review check_d7c453eee350_47 e = .triggerMatched ↔
      e.basis = check_d7c453eee350_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d7c453eee350_47.remainder = .yes :=
  trigger_iff check_d7c453eee350_47 e
example : tests check_d7c453eee350_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
