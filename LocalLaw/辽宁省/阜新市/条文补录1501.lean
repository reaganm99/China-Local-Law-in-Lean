import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第七条（节选）　鼓励和支持社会资本参与农村垃圾治理活动。
鼓励与支持事项
-/
def check_d37c537ce573_7 : Rule := ⟨.both, "", none, "社会资本参与农村垃圾治理活动"⟩
theorem rule_d37c537ce573_7 (e : Evidence) (c : Claim) :
    review check_d37c537ce573_7 e c = .matchesText ↔ applies check_d37c537ce573_7 e c :=
  matches_iff check_d37c537ce573_7 e c
example : tests check_d37c537ce573_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二十二条（节选）　鼓励和支持农业生产者和企业对秸秆等进行饲料化、肥料化、燃料化、原料化、基料化等综合利用。
鼓励与支持事项
-/
def check_d37c537ce573_22 : Rule := ⟨.both, "", none, "农业生产者和企业对秸秆等进行饲料化、肥料化、燃料化、原料化、基料化等综合利用"⟩
theorem rule_d37c537ce573_22 (e : Evidence) (c : Claim) :
    review check_d37c537ce573_22 e c = .matchesText ↔ applies check_d37c537ce573_22 e c :=
  matches_iff check_d37c537ce573_22 e c
example : tests check_d37c537ce573_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二十三条（节选）　鼓励和支持农业投入品生产者和经营者采取押金返还、积分兑换、以旧换新等方式回收农业投入品包装废弃物和废旧农用薄膜。
鼓励与支持事项
-/
def check_d37c537ce573_23 : Rule := ⟨.both, "", none, "农业投入品生产者和经营者采取押金返还、积分兑换、以旧换新等方式回收农业投入品包装废弃物和废旧农用薄膜"⟩
theorem rule_d37c537ce573_23 (e : Evidence) (c : Claim) :
    review check_d37c537ce573_23 e c = .matchesText ↔ applies check_d37c537ce573_23 e c :=
  matches_iff check_d37c537ce573_23 e c
example : tests check_d37c537ce573_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二十五条（节选）　鼓励和支持乡镇人民政府、村民委员会参与农村垃圾治理示范镇、示范村、示范街创建。
鼓励与支持事项
-/
def check_d37c537ce573_25 : Rule := ⟨.both, "", none, "乡镇人民政府、村民委员会参与农村垃圾治理示范镇、示范村、示范街创建"⟩
theorem rule_d37c537ce573_25 (e : Evidence) (c : Claim) :
    review check_d37c537ce573_25 e c = .matchesText ↔ applies check_d37c537ce573_25 e c :=
  matches_iff check_d37c537ce573_25 e c
example : tests check_d37c537ce573_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第六条（节选）　鼓励对违法停车、违法从事停车经营、擅自在公共停车位设置障碍物等违法行为进行举报。
鼓励事项
-/
def check_51a6279df315_6 : Rule := ⟨.encourage, "", none, "对违法停车、违法从事停车经营、擅自在公共停车位设置障碍物等违法行为进行举报"⟩
theorem rule_51a6279df315_6 (e : Evidence) (c : Claim) :
    review check_51a6279df315_6 e c = .matchesText ↔ applies check_51a6279df315_6 e c :=
  matches_iff check_51a6279df315_6 e c
example : tests check_51a6279df315_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第十五条（节选）　鼓励具备安全管理条件的国家机关、企事业单位、社会团体将其专用停车场在非工作时段向社会公众开放。
鼓励事项
-/
def check_51a6279df315_15 : Rule := ⟨.encourage, "", none, "具备安全管理条件的国家机关、企事业单位、社会团体将其专用停车场在非工作时段向社会公众开放"⟩
theorem rule_51a6279df315_15 (e : Evidence) (c : Claim) :
    review check_51a6279df315_15 e c = .matchesText ↔ applies check_51a6279df315_15 e c :=
  matches_iff check_51a6279df315_15 e c
example : tests check_51a6279df315_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第七条（节选）　鼓励和支持中小学校、大中专院校、行政学院等将工业遗产知识纳入地方课程内容。
鼓励与支持事项
-/
def check_4ce0517cf3b1_7 : Rule := ⟨.both, "", none, "中小学校、大中专院校、行政学院等将工业遗产知识纳入地方课程内容"⟩
theorem rule_4ce0517cf3b1_7 (e : Evidence) (c : Claim) :
    review check_4ce0517cf3b1_7 e c = .matchesText ↔ applies check_4ce0517cf3b1_7 e c :=
  matches_iff check_4ce0517cf3b1_7 e c
example : tests check_4ce0517cf3b1_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第十一条（节选）　鼓励和支持中小学校、大中专院校、行政学院等将查海文化知识纳入地方课程内容。
鼓励与支持事项
-/
def check_f1358fea9ff0_11 : Rule := ⟨.both, "", none, "中小学校、大中专院校、行政学院等将查海文化知识纳入地方课程内容"⟩
theorem rule_f1358fea9ff0_11 (e : Evidence) (c : Claim) :
    review check_f1358fea9ff0_11 e c = .matchesText ↔ applies check_f1358fea9ff0_11 e c :=
  matches_iff check_f1358fea9ff0_11 e c
example : tests check_f1358fea9ff0_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第十二条（节选）　鼓励和支持乡镇人民政府、村民委员会、村民小组参与清洁取暖示范镇、示范村、示范街创建。
鼓励与支持事项
-/
def check_272fcc10bcc2_12 : Rule := ⟨.both, "", none, "乡镇人民政府、村民委员会、村民小组参与清洁取暖示范镇、示范村、示范街创建"⟩
theorem rule_272fcc10bcc2_12 (e : Evidence) (c : Claim) :
    review check_272fcc10bcc2_12 e c = .matchesText ↔ applies check_272fcc10bcc2_12 e c :=
  matches_iff check_272fcc10bcc2_12 e c
example : tests check_272fcc10bcc2_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第六条（节选）　鼓励和支持社会资本参与细河流域治理、保护和开发利用。
鼓励与支持事项
-/
def check_99b2301e1739_6 : Rule := ⟨.both, "", none, "社会资本参与细河流域治理、保护和开发利用"⟩
theorem rule_99b2301e1739_6 (e : Evidence) (c : Claim) :
    review check_99b2301e1739_6 e c = .matchesText ↔ applies check_99b2301e1739_6 e c :=
  matches_iff check_99b2301e1739_6 e c
example : tests check_99b2301e1739_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第十三条（节选）　鼓励和支持社会资本和外资参与草原生态恢复示范区建设。
鼓励与支持事项
-/
def check_bdeef2c0502c_13 : Rule := ⟨.both, "", none, "社会资本和外资参与草原生态恢复示范区建设"⟩
theorem rule_bdeef2c0502c_13 (e : Evidence) (c : Claim) :
    review check_bdeef2c0502c_13 e c = .matchesText ↔ applies check_bdeef2c0502c_13 e c :=
  matches_iff check_bdeef2c0502c_13 e c
example : tests check_bdeef2c0502c_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第六条（节选）　鼓励和支持辽代城址、塔、墓葬所在地的村（居）民委员会引导村（居）民自觉保护辽代城址、塔、墓葬。
鼓励与支持事项
-/
def check_4552e5af0e39_6 : Rule := ⟨.both, "", none, "辽代城址、塔、墓葬所在地的村（居）民委员会引导村（居）民自觉保护辽代城址、塔、墓葬"⟩
theorem rule_4552e5af0e39_6 (e : Evidence) (c : Claim) :
    review check_4552e5af0e39_6 e c = .matchesText ↔ applies check_4552e5af0e39_6 e c :=
  matches_iff check_4552e5af0e39_6 e c
example : tests check_4552e5af0e39_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第十六条（节选）　鼓励和支持公民、法人和其他社会组织向市、县博物馆捐赠辽代城址、塔、墓葬相关的文物、资料等。
鼓励与支持事项
-/
def check_4552e5af0e39_16 : Rule := ⟨.both, "", none, "公民、法人和其他社会组织向市、县博物馆捐赠辽代城址、塔、墓葬相关的文物、资料等"⟩
theorem rule_4552e5af0e39_16 (e : Evidence) (c : Claim) :
    review check_4552e5af0e39_16 e c = .matchesText ↔ applies check_4552e5af0e39_16 e c :=
  matches_iff check_4552e5af0e39_16 e c
example : tests check_4552e5af0e39_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第十八条（节选）　鼓励和支持中小学校、大中专院校等将辽代城址、塔、墓葬保护纳入地方课程内容。
鼓励与支持事项
-/
def check_4552e5af0e39_18 : Rule := ⟨.both, "", none, "中小学校、大中专院校等将辽代城址、塔、墓葬保护纳入地方课程内容"⟩
theorem rule_4552e5af0e39_18 (e : Evidence) (c : Claim) :
    review check_4552e5af0e39_18 e c = .matchesText ↔ applies check_4552e5af0e39_18 e c :=
  matches_iff check_4552e5af0e39_18 e c
example : tests check_4552e5af0e39_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第七条（节选）　鼓励社会资本和外资参与防沙治沙。
鼓励事项
-/
def check_b8d03d69c54a_7 : Rule := ⟨.encourage, "", none, "社会资本和外资参与防沙治沙"⟩
theorem rule_b8d03d69c54a_7 (e : Evidence) (c : Claim) :
    review check_b8d03d69c54a_7 e c = .matchesText ↔ applies check_b8d03d69c54a_7 e c :=
  matches_iff check_b8d03d69c54a_7 e c
example : tests check_b8d03d69c54a_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
