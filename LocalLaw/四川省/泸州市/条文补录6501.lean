import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第九条（节选）　已产生业主委员会的，业主大会会议由任期内的业主委员会组织召开。
明示承办与办理环节
-/
def check_a28ed77b1bf1_9 : Rule :=
  ⟨"已产生业主委员会的，业主大会会议", false, .committee, "任期内的业主委员会", .operation, "组织召开"⟩
theorem rule_a28ed77b1bf1_9 (e : Evidence) :
    review check_a28ed77b1bf1_9 e = .matched ↔ confirmed check_a28ed77b1bf1_9 e :=
  matched_iff check_a28ed77b1bf1_9 e
example : tests check_a28ed77b1bf1_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第三十条（节选）　符合名录退出条件和申请退出条件的，由县（区）人民政府文化主管部门调查，
明示承办与办理环节
-/
def check_98c468a8704c_30 : Rule :=
  ⟨"符合名录退出条件和申请退出条件的，", false, .department, "县（区）人民政府文化主管部门", .supervision, "调查"⟩
theorem rule_98c468a8704c_30 (e : Evidence) :
    review check_98c468a8704c_30 e = .matched ↔ confirmed check_98c468a8704c_30 e :=
  matched_iff check_98c468a8704c_30 e
example : tests check_98c468a8704c_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第四十八条（节选）　逾期未改正的，由市人民政府取消其技艺代表人资格，
明示承办与办理环节
-/
def check_98c468a8704c_48 : Rule :=
  ⟨"逾期未改正的，", false, .government, "市人民政府", .response, "取消其技艺代表人资格"⟩
theorem rule_98c468a8704c_48 (e : Evidence) :
    review check_98c468a8704c_48 e = .matched ↔ confirmed check_98c468a8704c_48 e :=
  matched_iff check_98c468a8704c_48 e
example : tests check_98c468a8704c_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第四十九条（节选）　以欺骗、贿赂等不正当手段进入名录的，由市人民政府取消其名录保护。
明示承办与办理环节
-/
def check_98c468a8704c_49 : Rule :=
  ⟨"以欺骗、贿赂等不正当手段进入名录的，", false, .government, "市人民政府", .response, "取消其名录保护"⟩
theorem rule_98c468a8704c_49 (e : Evidence) :
    review check_98c468a8704c_49 e = .matched ↔ confirmed check_98c468a8704c_49 e :=
  matched_iff check_98c468a8704c_49 e
example : tests check_98c468a8704c_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第五十条（节选）　专家委员会成员在白酒历史文化遗产保护和发展工作中玩忽职守、滥用职权、徇私舞弊的，由市人民政府取消专家委员会成员资格，
明示承办与办理环节
-/
def check_98c468a8704c_50 : Rule :=
  ⟨"专家委员会成员在白酒历史文化遗产保护和发展工作中玩忽职守、滥用职权、徇私舞弊的，", false, .government, "市人民政府", .response, "取消专家委员会成员资格"⟩
theorem rule_98c468a8704c_50 (e : Evidence) :
    review check_98c468a8704c_50 e = .matched ↔ confirmed check_98c468a8704c_50 e :=
  matched_iff check_98c468a8704c_50 e
example : tests check_98c468a8704c_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
