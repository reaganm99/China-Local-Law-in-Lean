import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第三条（节选）　市、县（市）区人民政府应当加强对养犬管理工作的领导，监督、协调和保障养犬管理工作。
并列两项任务
-/
def check_039b165116c3_3 : Rule := ⟨"市、县（市）区人民政府", "加强对养犬管理工作的领导", "监督、协调和保障养犬管理工作", []⟩
theorem rule_039b165116c3_3 (x : Record) :
    review check_039b165116c3_3 x = .missing ↔ gap check_039b165116c3_3 x :=
  missing_iff check_039b165116c3_3 x
example : tests check_039b165116c3_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第十七条（节选）　市、县（市）区人民政府应当加强各类基础设施建设、维护和管理，加大对文明行为促进工作经费的投入，制定相关措施，推动文明行为促进工作与经济社会协调发展。
并列四项任务
-/
def check_46b432d5a4a8_17 : Rule := ⟨"市、县（市）区人民政府", "加强各类基础设施建设、维护和管理", "加大对文明行为促进工作经费的投入", ["制定相关措施", "推动文明行为促进工作与经济社会协调发展"]⟩
theorem rule_46b432d5a4a8_17 (x : Record) :
    review check_46b432d5a4a8_17 x = .missing ↔ gap check_46b432d5a4a8_17 x :=
  missing_iff check_46b432d5a4a8_17 x
example : tests check_46b432d5a4a8_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第六条（节选）　公民、法人和其他组织应当遵守爱国卫生行为规范，参加爱国卫生运动。
并列两项任务
-/
def check_c2289e226f3f_6 : Rule := ⟨"公民、法人和其他组织", "遵守爱国卫生行为规范", "参加爱国卫生运动", []⟩
theorem rule_c2289e226f3f_6 (x : Record) :
    review check_c2289e226f3f_6 x = .missing ↔ gap check_c2289e226f3f_6 x :=
  missing_iff check_c2289e226f3f_6 x
example : tests check_c2289e226f3f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第四条（节选）　市、县（市）区人民政府应当加大对物质文化遗产保护工作经费支持力度，鼓励单位和个人捐赠资助，统筹利用国家和省级文化遗产补助资金及专项资金。
并列三项任务
-/
def check_acbcc32b65b7_4 : Rule := ⟨"市、县（市）区人民政府", "加大对物质文化遗产保护工作经费支持力度", "鼓励单位和个人捐赠资助", ["统筹利用国家和省级文化遗产补助资金及专项资金"]⟩
theorem rule_acbcc32b65b7_4 (x : Record) :
    review check_acbcc32b65b7_4 x = .missing ↔ gap check_acbcc32b65b7_4 x :=
  missing_iff check_acbcc32b65b7_4 x
example : tests check_acbcc32b65b7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第六条（节选）　物质文化遗产保护主管部门应当规范物质文化遗产的调查、申报、登记、定级和公布程序，定期组织开展物质文化遗产普查。
并列两项任务
-/
def check_acbcc32b65b7_6 : Rule := ⟨"物质文化遗产保护主管部门", "规范物质文化遗产的调查、申报、登记、定级和公布程序", "定期组织开展物质文化遗产普查", []⟩
theorem rule_acbcc32b65b7_6 (x : Record) :
    review check_acbcc32b65b7_6 x = .missing ↔ gap check_acbcc32b65b7_6 x :=
  missing_iff check_acbcc32b65b7_6 x
example : tests check_acbcc32b65b7_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第七条（节选）　县（市、区）人民政府应当加强农田水利基本建设，建立四平玉米种植示范基地，提升种植标准化、规模化、品牌化水平。
并列三项任务
-/
def check_6c291a16b780_7 : Rule := ⟨"县（市、区）人民政府", "加强农田水利基本建设", "建立四平玉米种植示范基地", ["提升种植标准化、规模化、品牌化水平"]⟩
theorem rule_6c291a16b780_7 (x : Record) :
    review check_6c291a16b780_7 x = .missing ↔ gap check_6c291a16b780_7 x :=
  missing_iff check_6c291a16b780_7 x
example : tests check_6c291a16b780_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第十六条（节选）　粮食行业协会、农产品行业协会、玉米产品产销联盟等组织应当建立健全行业规范，发挥行业组织的协调、服务、自律等作用，促进四平玉米主食化产业发展。
并列三项任务
-/
def check_6c291a16b780_16 : Rule := ⟨"粮食行业协会、农产品行业协会、玉米产品产销联盟等组织", "建立健全行业规范", "发挥行业组织的协调、服务、自律等作用", ["促进四平玉米主食化产业发展"]⟩
theorem rule_6c291a16b780_16 (x : Record) :
    review check_6c291a16b780_16 x = .missing ↔ gap check_6c291a16b780_16 x :=
  missing_iff check_6c291a16b780_16 x
example : tests check_6c291a16b780_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
