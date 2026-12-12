import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第十条（节选）　鼓励居（村）民会议、业主大会就遛犬时间、区域、粪便处置等事项依法制定文明公约。
鼓励事项
-/
def check_f16a70cecd1a_10 : Rule := ⟨.encourage, "", none, "居（村）民会议、业主大会就遛犬时间、区域、粪便处置等事项依法制定文明公约"⟩
theorem rule_f16a70cecd1a_10 (e : Evidence) (c : Claim) :
    review check_f16a70cecd1a_10 e c = .matchesText ↔ applies check_f16a70cecd1a_10 e c :=
  matches_iff check_f16a70cecd1a_10 e c
example : tests check_f16a70cecd1a_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第十一条（节选）　鼓励养犬协会、动物保护组织、志愿服务组织等依法参与养犬管理活动。
鼓励事项
-/
def check_f16a70cecd1a_11 : Rule := ⟨.encourage, "", none, "养犬协会、动物保护组织、志愿服务组织等依法参与养犬管理活动"⟩
theorem rule_f16a70cecd1a_11 (e : Evidence) (c : Claim) :
    review check_f16a70cecd1a_11 e c = .matchesText ↔ applies check_f16a70cecd1a_11 e c :=
  matches_iff check_f16a70cecd1a_11 e c
example : tests check_f16a70cecd1a_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第四十八条（节选）　鼓励村（居）民整齐堆放生产工具、农用物资、生活用品、秸秆柴草等；
鼓励事项
-/
def check_6b618fdf92f3_48 : Rule := ⟨.encourage, "", none, "村（居）民整齐堆放生产工具、农用物资、生活用品、秸秆柴草等"⟩
theorem rule_6b618fdf92f3_48 (e : Evidence) (c : Claim) :
    review check_6b618fdf92f3_48 e c = .matchesText ↔ applies check_6b618fdf92f3_48 e c :=
  matches_iff check_6b618fdf92f3_48 e c
example : tests check_6b618fdf92f3_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二十七条（节选）　鼓励开展与历史文化遗址有关的文艺创作、学术研究、教学科研等活动。
鼓励事项
-/
def check_c2bddb678f07_27 : Rule := ⟨.encourage, "", none, "开展与历史文化遗址有关的文艺创作、学术研究、教学科研等活动"⟩
theorem rule_c2bddb678f07_27 (e : Evidence) (c : Claim) :
    review check_c2bddb678f07_27 e c = .matchesText ↔ applies check_c2bddb678f07_27 e c :=
  matches_iff check_c2bddb678f07_27 e c
example : tests check_c2bddb678f07_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第十六条（节选）　鼓励社会资本参与建设和经营停车设施。
鼓励事项
-/
def check_cf3157517ad5_16 : Rule := ⟨.encourage, "", none, "社会资本参与建设和经营停车设施"⟩
theorem rule_cf3157517ad5_16 (e : Evidence) (c : Claim) :
    review check_cf3157517ad5_16 e c = .matchesText ↔ applies check_cf3157517ad5_16 e c :=
  matches_iff check_cf3157517ad5_16 e c
example : tests check_cf3157517ad5_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第二十八条（节选）　鼓励实行市场调节价的机动车停车设施实行不少于三十分钟的免费停放时限。
鼓励事项
-/
def check_cf3157517ad5_28 : Rule := ⟨.encourage, "", none, "实行市场调节价的机动车停车设施实行不少于三十分钟的免费停放时限"⟩
theorem rule_cf3157517ad5_28 (e : Evidence) (c : Claim) :
    review check_cf3157517ad5_28 e c = .matchesText ↔ applies check_cf3157517ad5_28 e c :=
  matches_iff check_cf3157517ad5_28 e c
example : tests check_cf3157517ad5_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第十一条（节选）　鼓励单位和个人参加市容和环境卫生公益活动。
鼓励事项
-/
def check_76429ab315e3_11 : Rule := ⟨.encourage, "", none, "单位和个人参加市容和环境卫生公益活动"⟩
theorem rule_76429ab315e3_11 (e : Evidence) (c : Claim) :
    review check_76429ab315e3_11 e c = .matchesText ↔ applies check_76429ab315e3_11 e c :=
  matches_iff check_76429ab315e3_11 e c
example : tests check_76429ab315e3_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第三十三条（节选）　鼓励非规模化畜禽养殖者自行建设畜禽养殖废弃物综合利用和无害化处理设施。
鼓励事项
-/
def check_958467b713fd_33 : Rule := ⟨.encourage, "", none, "非规模化畜禽养殖者自行建设畜禽养殖废弃物综合利用和无害化处理设施"⟩
theorem rule_958467b713fd_33 (e : Evidence) (c : Claim) :
    review check_958467b713fd_33 e c = .matchesText ↔ applies check_958467b713fd_33 e c :=
  matches_iff check_958467b713fd_33 e c
example : tests check_958467b713fd_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第二十五条（节选）　鼓励社会资本参与海绵城市投资、建设和运行管理。
鼓励事项
-/
def check_660871b695af_25 : Rule := ⟨.encourage, "", none, "社会资本参与海绵城市投资、建设和运行管理"⟩
theorem rule_660871b695af_25 (e : Evidence) (c : Claim) :
    review check_660871b695af_25 e c = .matchesText ↔ applies check_660871b695af_25 e c :=
  matches_iff check_660871b695af_25 e c
example : tests check_660871b695af_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第五条（节选）　鼓励运用数字化、智能化等新技术、新方法提高物业管理质量和服务水平。
鼓励事项
-/
def check_f64256987074_5 : Rule := ⟨.encourage, "", none, "运用数字化、智能化等新技术、新方法提高物业管理质量和服务水平"⟩
theorem rule_f64256987074_5 (e : Evidence) (c : Claim) :
    review check_f64256987074_5 e c = .matchesText ↔ applies check_f64256987074_5 e c :=
  matches_iff check_f64256987074_5 e c
example : tests check_f64256987074_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
