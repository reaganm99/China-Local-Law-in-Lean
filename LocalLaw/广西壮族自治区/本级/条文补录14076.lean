import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第六十三条（节选）　县级以上人民政府应当建立健全城乡统一的社会保障制度，
建立与健全事项
-/
def check_0abd633ae6c7_63 : Rule := ⟨.both, "县级以上人民政府", "城乡统一的社会保障制度"⟩
theorem rule_0abd633ae6c7_63 (e : Evidence) :
    review check_0abd633ae6c7_63 e = .missing ↔ gap check_0abd633ae6c7_63 e :=
  gap_iff check_0abd633ae6c7_63 e
example : tests check_0abd633ae6c7_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三十一条（节选）　自治区人民政府及其有关部门应当建立以创新能力、质量、实效、贡献为导向的种业人才评价体系，
建立或设立事项
-/
def check_d4664004c6ae_31 : Rule := ⟨.establish, "自治区人民政府及其有关部门", "以创新能力、质量、实效、贡献为导向的种业人才评价体系"⟩
theorem rule_d4664004c6ae_31 (e : Evidence) :
    review check_d4664004c6ae_31 e = .missing ↔ gap check_d4664004c6ae_31 e :=
  gap_iff check_d4664004c6ae_31 e
example : tests check_d4664004c6ae_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十二条（节选）　学校、幼儿园、托儿所应当建立健全卫生保健制度，
建立与健全事项
-/
def check_8874921c0d76_22 : Rule := ⟨.both, "学校、幼儿园、托儿所", "卫生保健制度"⟩
theorem rule_8874921c0d76_22 (e : Evidence) :
    review check_8874921c0d76_22 e = .missing ↔ gap check_8874921c0d76_22 e :=
  gap_iff check_8874921c0d76_22 e
example : tests check_8874921c0d76_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二十一条（节选）　县级以上人民政府应当建立健全社会稳定风险评估机制，
建立与健全事项
-/
def check_1f21668d2bba_21 : Rule := ⟨.both, "县级以上人民政府", "社会稳定风险评估机制"⟩
theorem rule_1f21668d2bba_21 (e : Evidence) :
    review check_1f21668d2bba_21 e = .missing ↔ gap check_1f21668d2bba_21 e :=
  gap_iff check_1f21668d2bba_21 e
example : tests check_1f21668d2bba_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第四条（节选）　县级以上人民政府应当将红十字事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bedbd3cbe742_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "红十字事业"⟩
theorem rule_bedbd3cbe742_4 (e : Evidence) :
    review check_bedbd3cbe742_4 e = .missing ↔ gap check_bedbd3cbe742_4 e :=
  gap_iff check_bedbd3cbe742_4 e
example : tests check_bedbd3cbe742_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十二条（节选）　县级以上人民政府应当完善养老服务从业人员福利待遇制度，
健全或完善事项
-/
def check_d3d3cafba063_32 : Rule := ⟨.improve, "县级以上人民政府", "养老服务从业人员福利待遇制度"⟩
theorem rule_d3d3cafba063_32 (e : Evidence) :
    review check_d3d3cafba063_32 e = .missing ↔ gap check_d3d3cafba063_32 e :=
  gap_iff check_d3d3cafba063_32 e
example : tests check_d3d3cafba063_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第四条（节选）　梧州市人民政府负责骑楼街区的保护和管理，应当将骑楼街区的保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_224adb9e9170_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "梧州市人民政府负责骑楼街区的保护和管理，", "骑楼街区的保护"⟩
theorem rule_224adb9e9170_4 (e : Evidence) :
    review check_224adb9e9170_4 e = .missing ↔ gap check_224adb9e9170_4 e :=
  gap_iff check_224adb9e9170_4 e
example : tests check_224adb9e9170_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十一条（节选）　水能资源开发利用项目业主和其委托的经营者是项目的安全生产责任主体，应当建立健全管理制度，
建立与健全事项
-/
def check_dcc5af0d7460_21 : Rule := ⟨.both, "水能资源开发利用项目业主和其委托的经营者是项目的安全生产责任主体，", "管理制度"⟩
theorem rule_dcc5af0d7460_21 (e : Evidence) :
    review check_dcc5af0d7460_21 e = .missing ↔ gap check_dcc5af0d7460_21 e :=
  gap_iff check_dcc5af0d7460_21 e
example : tests check_dcc5af0d7460_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二十五条（节选）　燃气经营者应当建立健全燃气用户安全用气检查制度，
建立与健全事项
-/
def check_b298f7706940_25 : Rule := ⟨.both, "燃气经营者", "燃气用户安全用气检查制度"⟩
theorem rule_b298f7706940_25 (e : Evidence) :
    review check_b298f7706940_25 e = .missing ↔ gap check_b298f7706940_25 e :=
  gap_iff check_b298f7706940_25 e
example : tests check_b298f7706940_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十一条（节选）　县级以上人民政府应当建立企业技术需求信息与科技创新人才交互服务机制，
建立或设立事项
-/
def check_54b7a84fb807_21 : Rule := ⟨.establish, "县级以上人民政府", "企业技术需求信息与科技创新人才交互服务机制"⟩
theorem rule_54b7a84fb807_21 (e : Evidence) :
    review check_54b7a84fb807_21 e = .missing ↔ gap check_54b7a84fb807_21 e :=
  gap_iff check_54b7a84fb807_21 e
example : tests check_54b7a84fb807_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
