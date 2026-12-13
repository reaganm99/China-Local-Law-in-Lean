import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第二十八条（节选）　有关的专门委员会或者常务委员会有关工作机构应当对地方性法规案的必要性、合法性、可行性进行审查，
对字限定与同案行为核对
-/
def check_84393de6381b_28 : Rule :=
  ⟨"有关的专门委员会或者常务委员会有关工作机构", false, .regarding, "地方性法规案的必要性、合法性、可行性", "进行", "审查"⟩
theorem rule_84393de6381b_28 (e : Evidence) :
    review check_84393de6381b_28 e = .matched ↔ confirmed check_84393de6381b_28 e :=
  matched_iff check_84393de6381b_28 e
example : tests check_84393de6381b_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第六十五条（节选）　常务委员会法制工作机构，可以对地方性法规的询问予以答复，
对字限定与同案行为核对
-/
def check_84393de6381b_65 : Rule :=
  ⟨"常务委员会法制工作机构，", true, .regarding, "地方性法规的询问", "予以", "答复"⟩
theorem rule_84393de6381b_65 (e : Evidence) :
    review check_84393de6381b_65 e = .matched ↔ confirmed check_84393de6381b_65 e :=
  matched_iff check_84393de6381b_65 e
example : tests check_84393de6381b_65 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第四条（节选）　市、旗（市、区）人民政府应当对本行政区域的大气环境质量负责，
对字限定与同案行为核对
-/
def check_41f11edd2e60_4 : Rule :=
  ⟨"市、旗（市、区）人民政府", false, .regarding, "本行政区域的大气环境质量", "负责", ""⟩
theorem rule_41f11edd2e60_4 (e : Evidence) :
    review check_41f11edd2e60_4 e = .matched ↔ confirmed check_41f11edd2e60_4 e :=
  matched_iff check_41f11edd2e60_4 e
example : tests check_41f11edd2e60_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第八条（节选）　旗（市、区）人民政府应当在所辖区域内适当地点设立公共文明祭祀场所，
在字限定与同案行为核对
-/
def check_d0747b4b4e1d_8 : Rule :=
  ⟨"旗（市、区）人民政府", false, .setting, "所辖区域内适当地点", "设立", "公共文明祭祀场所"⟩
theorem rule_d0747b4b4e1d_8 (e : Evidence) :
    review check_d0747b4b4e1d_8 e = .matched ↔ confirmed check_d0747b4b4e1d_8 e :=
  matched_iff check_d0747b4b4e1d_8 e
example : tests check_d0747b4b4e1d_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第四十条（节选）　市、旗（市、区）人民政府及有关部门应当对实施见义勇为、参与慈善和志愿服务活动、关爱特殊群体的行为人进行鼓励和褒奖，
对字限定与同案行为核对
-/
def check_f609c299a580_40 : Rule :=
  ⟨"市、旗（市、区）人民政府及有关部门", false, .regarding, "实施见义勇为、参与慈善和志愿服务活动、关爱特殊群体的行为人", "进行", "鼓励和褒奖"⟩
theorem rule_f609c299a580_40 (e : Evidence) :
    review check_f609c299a580_40 e = .matched ↔ confirmed check_f609c299a580_40 e :=
  matched_iff check_f609c299a580_40 e
example : tests check_f609c299a580_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第十一条（节选）　矿产资源开发应当与环境保护、资源保护、城乡建设相协调，
与字限定与同案行为核对
-/
def check_9440267c77ff_11 : Rule :=
  ⟨"矿产资源开发", false, .withParty, "环境保护、资源保护、城乡建设", "相协调", ""⟩
theorem rule_9440267c77ff_11 (e : Evidence) :
    review check_9440267c77ff_11 e = .matched ↔ confirmed check_9440267c77ff_11 e :=
  matched_iff check_9440267c77ff_11 e
example : tests check_9440267c77ff_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第三十七条（节选）　采矿权人拒不履行矿山地质环境治理恢复义务的，市、旗（市、区）人民政府自然资源主管部门应当将其违法违规信息纳入全国信用信息共享平台并向社会公布，
将字限定与同案行为核对
-/
def check_9440267c77ff_37 : Rule :=
  ⟨"采矿权人拒不履行矿山地质环境治理恢复义务的，市、旗（市、区）人民政府自然资源主管部门", false, .object, "其违法违规信息", "纳入", "全国信用信息共享平台并向社会公布"⟩
theorem rule_9440267c77ff_37 (e : Evidence) :
    review check_9440267c77ff_37 e = .matched ↔ confirmed check_9440267c77ff_37 e :=
  matched_iff check_9440267c77ff_37 e
example : tests check_9440267c77ff_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
