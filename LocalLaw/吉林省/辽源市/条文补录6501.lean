import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第三十七条（节选）　违反本条例规定，私搭乱建生产生活用房和畜禽养殖棚圈的，由乡（镇）人民政府责令限期拆除。
明示承办与办理环节
-/
def check_b3804afb5945_37 : Rule :=
  ⟨"违反本条例规定，私搭乱建生产生活用房和畜禽养殖棚圈的，", false, .government, "乡（镇）人民政府", .order, "责令限期拆除"⟩
theorem rule_b3804afb5945_37 (e : Evidence) :
    review check_b3804afb5945_37 e = .matched ↔ confirmed check_b3804afb5945_37 e :=
  matched_iff check_b3804afb5945_37 e
example : tests check_b3804afb5945_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第十九条（节选）　涉及城乡社区公共利益的重大决策事项、群众关心的民生实事和重要事项等，由居（村）民委员会定期组织开展民主协商，
明示承办与办理环节
-/
def check_81363e7a7b78_19 : Rule :=
  ⟨"涉及城乡社区公共利益的重大决策事项、群众关心的民生实事和重要事项等，", false, .organization, "居（村）民委员会定期组织", .operation, "开展民主协商"⟩
theorem rule_81363e7a7b78_19 (e : Evidence) :
    review check_81363e7a7b78_19 e = .matched ↔ confirmed check_81363e7a7b78_19 e :=
  matched_iff check_81363e7a7b78_19 e
example : tests check_81363e7a7b78_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第四十六条（节选）　因城市建设需要必须迁移供热设施的，建设单位应当与供热经营企业签订迁移协议，由供热经营企业组织实施。
明示承办与办理环节
-/
def check_8899824e13c3_46 : Rule :=
  ⟨"因城市建设需要必须迁移供热设施的，建设单位应当与供热经营企业签订迁移协议，", false, .organization, "供热经营企业组织", .operation, "实施"⟩
theorem rule_8899824e13c3_46 (e : Evidence) :
    review check_8899824e13c3_46 e = .matched ↔ confirmed check_8899824e13c3_46 e :=
  matched_iff check_8899824e13c3_46 e
example : tests check_8899824e13c3_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第六十条（节选）　供热经营企业违反本条例规定，无法保证供热区域安全稳定供热的，由市城市供热主管部门责令限期改正;逾期未改正的,依法吊销供热经营许可证。
明示承办与办理环节
-/
def check_8899824e13c3_60 : Rule :=
  ⟨"供热经营企业违反本条例规定，无法保证供热区域安全稳定供热的，", false, .department, "市城市供热主管部门", .order, "责令限期改正;逾期未改正的,依法吊销供热经营许可证"⟩
theorem rule_8899824e13c3_60 (e : Evidence) :
    review check_8899824e13c3_60 e = .matched ↔ confirmed check_8899824e13c3_60 e :=
  matched_iff check_8899824e13c3_60 e
example : tests check_8899824e13c3_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第十七条（节选）　煤矿文化遗产无法实施原址保护，确需迁移异地保护或者拆除的，由市人民政府文化主管部门审核，
明示承办与办理环节
-/
def check_734a06b70d45_17 : Rule :=
  ⟨"煤矿文化遗产无法实施原址保护，确需迁移异地保护或者拆除的，", false, .department, "市人民政府文化主管部门", .approval, "审核"⟩
theorem rule_734a06b70d45_17 (e : Evidence) :
    review check_734a06b70d45_17 e = .matched ↔ confirmed check_734a06b70d45_17 e :=
  matched_iff check_734a06b70d45_17 e
example : tests check_734a06b70d45_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
