import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文节选
第六条（节选）　鼓励采取招标方式选聘物业服务企业。
鼓励事项
-/
def check_205aa8142ac2_6 : Rule := ⟨.encourage, "", none, "采取招标方式选聘物业服务企业"⟩
theorem rule_205aa8142ac2_6 (e : Evidence) (c : Claim) :
    review check_205aa8142ac2_6 e c = .matchesText ↔ applies check_205aa8142ac2_6 e c :=
  matches_iff check_205aa8142ac2_6 e c
example : tests check_205aa8142ac2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常德市促进合成生物制造产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f
原文节选
第六条（节选）　鼓励企业、行业协会、产业技术联盟制定企业标准和团体标准。
鼓励事项
-/
def check_3db92d1e9ae2_6 : Rule := ⟨.encourage, "", none, "企业、行业协会、产业技术联盟制定企业标准和团体标准"⟩
theorem rule_3db92d1e9ae2_6 (e : Evidence) (c : Claim) :
    review check_3db92d1e9ae2_6 e c = .matchesText ↔ applies check_3db92d1e9ae2_6 e c :=
  matches_iff check_3db92d1e9ae2_6 e c
example : tests check_3db92d1e9ae2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常德市促进合成生物制造产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f
原文节选
第十三条（节选）　支持企业创建院士工作站、博士后科研工作站。
支持事项
-/
def check_3db92d1e9ae2_13 : Rule := ⟨.support, "", none, "企业创建院士工作站、博士后科研工作站"⟩
theorem rule_3db92d1e9ae2_13 (e : Evidence) (c : Claim) :
    review check_3db92d1e9ae2_13 e c = .matchesText ↔ applies check_3db92d1e9ae2_13 e c :=
  matches_iff check_3db92d1e9ae2_13 e c
example : tests check_3db92d1e9ae2_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第二十四条（节选）　支持新建住房采用装配式建筑。
支持事项
-/
def check_b4cd5f3e43f3_24 : Rule := ⟨.support, "", none, "新建住房采用装配式建筑"⟩
theorem rule_b4cd5f3e43f3_24 (e : Evidence) (c : Claim) :
    review check_b4cd5f3e43f3_24 e c = .matchesText ↔ applies check_b4cd5f3e43f3_24 e c :=
  matches_iff check_b4cd5f3e43f3_24 e c
example : tests check_b4cd5f3e43f3_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第十五条（节选）　鼓励沅江上行驶的船舶及其他水上载人工具使用清洁能源；
鼓励事项
-/
def check_9be2a5f6bec0_15 : Rule := ⟨.encourage, "", none, "沅江上行驶的船舶及其他水上载人工具使用清洁能源"⟩
theorem rule_9be2a5f6bec0_15 (e : Evidence) (c : Claim) :
    review check_9be2a5f6bec0_15 e c = .matchesText ↔ applies check_9be2a5f6bec0_15 e c :=
  matches_iff check_9be2a5f6bec0_15 e c
example : tests check_9be2a5f6bec0_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常德市平安建设网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814
原文节选
第八条（节选）　鼓励乡镇人民政府、街道办事处为网格长、网格员购买人身意外伤害保险。
鼓励事项
-/
def check_7474dc42e152_8 : Rule := ⟨.encourage, "", none, "乡镇人民政府、街道办事处为网格长、网格员购买人身意外伤害保险"⟩
theorem rule_7474dc42e152_8 (e : Evidence) (c : Claim) :
    review check_7474dc42e152_8 e c = .matchesText ↔ applies check_7474dc42e152_8 e c :=
  matches_iff check_7474dc42e152_8 e c
example : tests check_7474dc42e152_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第七条（节选）　鼓励选择步行、骑自行车、乘坐公共交通工具等绿色低碳出行方式。
鼓励事项
-/
def check_4abf8979d4ce_7 : Rule := ⟨.encourage, "", none, "选择步行、骑自行车、乘坐公共交通工具等绿色低碳出行方式"⟩
theorem rule_4abf8979d4ce_7 (e : Evidence) (c : Claim) :
    review check_4abf8979d4ce_7 e c = .matchesText ↔ applies check_4abf8979d4ce_7 e c :=
  matches_iff check_4abf8979d4ce_7 e c
example : tests check_4abf8979d4ce_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第十条（节选）　鼓励用餐使用公筷公勺或者实行分餐制。
鼓励事项
-/
def check_4abf8979d4ce_10 : Rule := ⟨.encourage, "", none, "用餐使用公筷公勺或者实行分餐制"⟩
theorem rule_4abf8979d4ce_10 (e : Evidence) (c : Claim) :
    review check_4abf8979d4ce_10 e c = .matchesText ↔ applies check_4abf8979d4ce_10 e c :=
  matches_iff check_4abf8979d4ce_10 e c
example : tests check_4abf8979d4ce_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
