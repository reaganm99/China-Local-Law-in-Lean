import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第十一条（节选）　鼓励保险机构开展专利保险业务。
鼓励事项
-/
def check_aeb4c8f906f4_11 : Rule := ⟨.encourage, "", none, "保险机构开展专利保险业务"⟩
theorem rule_aeb4c8f906f4_11 (e : Evidence) (c : Claim) :
    review check_aeb4c8f906f4_11 e c = .matchesText ↔ applies check_aeb4c8f906f4_11 e c :=
  matches_iff check_aeb4c8f906f4_11 e c
example : tests check_aeb4c8f906f4_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第十二条（节选）　鼓励专利权人通过专利权开放许可促进专利资源共享。
鼓励事项
-/
def check_aeb4c8f906f4_12 : Rule := ⟨.encourage, "", none, "专利权人通过专利权开放许可促进专利资源共享"⟩
theorem rule_aeb4c8f906f4_12 (e : Evidence) (c : Claim) :
    review check_aeb4c8f906f4_12 e c = .matchesText ↔ applies check_aeb4c8f906f4_12 e c :=
  matches_iff check_aeb4c8f906f4_12 e c
example : tests check_aeb4c8f906f4_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第十三条（节选）　鼓励社会力量举办中医医疗机构。
鼓励事项
-/
def check_2856aecad94c_13 : Rule := ⟨.encourage, "", none, "社会力量举办中医医疗机构"⟩
theorem rule_2856aecad94c_13 (e : Evidence) (c : Claim) :
    review check_2856aecad94c_13 e c = .matchesText ↔ applies check_2856aecad94c_13 e c :=
  matches_iff check_2856aecad94c_13 e c
example : tests check_2856aecad94c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第二十四条（节选）　鼓励和支持有条件的公用企事业单位、金融机构将其涉及市场主体的服务事项进驻政务服务大厅统一办理。
鼓励与支持事项
-/
def check_b0874dab98fa_24 : Rule := ⟨.both, "", some "有条件的", "公用企事业单位、金融机构将其涉及市场主体的服务事项进驻政务服务大厅统一办理"⟩
theorem rule_b0874dab98fa_24 (e : Evidence) (c : Claim) :
    review check_b0874dab98fa_24 e c = .matchesText ↔ applies check_b0874dab98fa_24 e c :=
  matches_iff check_b0874dab98fa_24 e c
example : tests check_b0874dab98fa_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第八条（节选）　鼓励社会力量依法设立促进科技成果转化奖。
鼓励事项
-/
def check_ea0b539ec18d_8 : Rule := ⟨.encourage, "", none, "社会力量依法设立促进科技成果转化奖"⟩
theorem rule_ea0b539ec18d_8 (e : Evidence) (c : Claim) :
    review check_ea0b539ec18d_8 e c = .matchesText ↔ applies check_ea0b539ec18d_8 e c :=
  matches_iff check_ea0b539ec18d_8 e c
example : tests check_ea0b539ec18d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第二十九条（节选）　鼓励和支持企业通过股权交易、依法发行股票和债券等直接融资方式为科技成果转化项目进行融资。
鼓励与支持事项
-/
def check_ea0b539ec18d_29 : Rule := ⟨.both, "", none, "企业通过股权交易、依法发行股票和债券等直接融资方式为科技成果转化项目进行融资"⟩
theorem rule_ea0b539ec18d_29 (e : Evidence) (c : Claim) :
    review check_ea0b539ec18d_29 e c = .matchesText ↔ applies check_ea0b539ec18d_29 e c :=
  matches_iff check_ea0b539ec18d_29 e c
example : tests check_ea0b539ec18d_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第二十九条（节选）　鼓励国家机关、企业事业单位和其他组织向社会开放内部的体育设施。
鼓励事项
-/
def check_525242599ec7_29 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织向社会开放内部的体育设施"⟩
theorem rule_525242599ec7_29 (e : Evidence) (c : Claim) :
    review check_525242599ec7_29 e c = .matchesText ↔ applies check_525242599ec7_29 e c :=
  matches_iff check_525242599ec7_29 e c
example : tests check_525242599ec7_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第二十九条（节选）　鼓励实行市场调节价的旅游景区景点对辅警免收或者减收门票费用。
鼓励事项
-/
def check_8259e09b21f0_29 : Rule := ⟨.encourage, "", none, "实行市场调节价的旅游景区景点对辅警免收或者减收门票费用"⟩
theorem rule_8259e09b21f0_29 (e : Evidence) (c : Claim) :
    review check_8259e09b21f0_29 e c = .matchesText ↔ applies check_8259e09b21f0_29 e c :=
  matches_iff check_8259e09b21f0_29 e c
example : tests check_8259e09b21f0_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第十一条（节选）　鼓励和支持企事业单位、社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作。
鼓励与支持事项
-/
def check_a22419e101fd_11 : Rule := ⟨.both, "", none, "企事业单位、社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作"⟩
theorem rule_a22419e101fd_11 (e : Evidence) (c : Claim) :
    review check_a22419e101fd_11 e c = .matchesText ↔ applies check_a22419e101fd_11 e c :=
  matches_iff check_a22419e101fd_11 e c
example : tests check_a22419e101fd_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第二十二条（节选）　鼓励有条件的村（居）民委员会、社区服务机构为受害人提供应急庇护救助服务。
鼓励事项
-/
def check_a22419e101fd_22 : Rule := ⟨.encourage, "", some "有条件的", "村（居）民委员会、社区服务机构为受害人提供应急庇护救助服务"⟩
theorem rule_a22419e101fd_22 (e : Evidence) (c : Claim) :
    review check_a22419e101fd_22 e c = .matchesText ↔ applies check_a22419e101fd_22 e c :=
  matches_iff check_a22419e101fd_22 e c
example : tests check_a22419e101fd_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第二十八条（节选）　鼓励和支持社会工作服务机构、法律服务机构等社会组织为家庭暴力受害人提供应急庇护、心理辅导、家庭教育指导、法律咨询等救助服务。
鼓励与支持事项
-/
def check_a22419e101fd_28 : Rule := ⟨.both, "", none, "社会工作服务机构、法律服务机构等社会组织为家庭暴力受害人提供应急庇护、心理辅导、家庭教育指导、法律咨询等救助服务"⟩
theorem rule_a22419e101fd_28 (e : Evidence) (c : Claim) :
    review check_a22419e101fd_28 e c = .matchesText ↔ applies check_a22419e101fd_28 e c :=
  matches_iff check_a22419e101fd_28 e c
example : tests check_a22419e101fd_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第二十三条（节选）　鼓励可可西里自然遗产地的州、县人民政府和自然遗产地管理机构依法采用特许经营的方式实施基础设施建设。
鼓励事项
-/
def check_a5cdea476cfb_23 : Rule := ⟨.encourage, "", none, "可可西里自然遗产地的州、县人民政府和自然遗产地管理机构依法采用特许经营的方式实施基础设施建设"⟩
theorem rule_a5cdea476cfb_23 (e : Evidence) (c : Claim) :
    review check_a5cdea476cfb_23 e c = .matchesText ↔ applies check_a5cdea476cfb_23 e c :=
  matches_iff check_a5cdea476cfb_23 e c
example : tests check_a5cdea476cfb_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第三十九条（节选）　鼓励生产、进口、销售和使用低毒、低挥发性有机溶剂。
鼓励事项
-/
def check_938f4dc14bcd_39 : Rule := ⟨.encourage, "", none, "生产、进口、销售和使用低毒、低挥发性有机溶剂"⟩
theorem rule_938f4dc14bcd_39 (e : Evidence) (c : Claim) :
    review check_938f4dc14bcd_39 e c = .matchesText ↔ applies check_938f4dc14bcd_39 e c :=
  matches_iff check_938f4dc14bcd_39 e c
example : tests check_938f4dc14bcd_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第十一条（节选）　鼓励生产经营单位制定或者执行高于国家标准、行业标准、地方标准的保障安全生产的企业标准。
鼓励事项
-/
def check_4a0c77326696_11 : Rule := ⟨.encourage, "", none, "生产经营单位制定或者执行高于国家标准、行业标准、地方标准的保障安全生产的企业标准"⟩
theorem rule_4a0c77326696_11 (e : Evidence) (c : Claim) :
    review check_4a0c77326696_11 e c = .matchesText ↔ applies check_4a0c77326696_11 e c :=
  matches_iff check_4a0c77326696_11 e c
example : tests check_4a0c77326696_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第八条（节选）　鼓励省内经济较发达的地区和社会力量支援边远贫困地区的义务教育事业。
鼓励事项
-/
def check_824ff4829c3a_8 : Rule := ⟨.encourage, "", none, "省内经济较发达的地区和社会力量支援边远贫困地区的义务教育事业"⟩
theorem rule_824ff4829c3a_8 (e : Evidence) (c : Claim) :
    review check_824ff4829c3a_8 e c = .matchesText ↔ applies check_824ff4829c3a_8 e c :=
  matches_iff check_824ff4829c3a_8 e c
example : tests check_824ff4829c3a_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第四十六条（节选）　鼓励循环使用教科书。
鼓励事项
-/
def check_824ff4829c3a_46 : Rule := ⟨.encourage, "", none, "循环使用教科书"⟩
theorem rule_824ff4829c3a_46 (e : Evidence) (c : Claim) :
    review check_824ff4829c3a_46 e c = .matchesText ↔ applies check_824ff4829c3a_46 e c :=
  matches_iff check_824ff4829c3a_46 e c
example : tests check_824ff4829c3a_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十二条（节选）　鼓励生产者制定并实施具有竞争力或者高于国家标准、行业标准的企业内控产品质量标准。
鼓励事项
-/
def check_21f017c20b8f_22 : Rule := ⟨.encourage, "", none, "生产者制定并实施具有竞争力或者高于国家标准、行业标准的企业内控产品质量标准"⟩
theorem rule_21f017c20b8f_22 (e : Evidence) (c : Claim) :
    review check_21f017c20b8f_22 e c = .matchesText ↔ applies check_21f017c20b8f_22 e c :=
  matches_iff check_21f017c20b8f_22 e c
example : tests check_21f017c20b8f_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第六条（节选）　鼓励公民、法人和其他组织参与文物保护活动。
鼓励事项
-/
def check_b050fcd417b2_6 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与文物保护活动"⟩
theorem rule_b050fcd417b2_6 (e : Evidence) (c : Claim) :
    review check_b050fcd417b2_6 e c = .matchesText ↔ applies check_b050fcd417b2_6 e c :=
  matches_iff check_b050fcd417b2_6 e c
example : tests check_b050fcd417b2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三十八条（节选）　鼓励公民、法人及其他组织依法设立非国有文物收藏单位或者场所。
鼓励事项
-/
def check_b050fcd417b2_38 : Rule := ⟨.encourage, "", none, "公民、法人及其他组织依法设立非国有文物收藏单位或者场所"⟩
theorem rule_b050fcd417b2_38 (e : Evidence) (c : Claim) :
    review check_b050fcd417b2_38 e c = .matchesText ↔ applies check_b050fcd417b2_38 e c :=
  matches_iff check_b050fcd417b2_38 e c
example : tests check_b050fcd417b2_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第四十二条（节选）　鼓励公民、法人和其他组织通过合法方式收藏和依法保护民族文物和宗教文物。
鼓励事项
-/
def check_b050fcd417b2_42 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过合法方式收藏和依法保护民族文物和宗教文物"⟩
theorem rule_b050fcd417b2_42 (e : Evidence) (c : Claim) :
    review check_b050fcd417b2_42 e c = .matchesText ↔ applies check_b050fcd417b2_42 e c :=
  matches_iff check_b050fcd417b2_42 e c
example : tests check_b050fcd417b2_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第四条（节选）　鼓励健康适龄的国家工作人员、现役军人、高等学校在校学生每两年献血一次以上。
鼓励事项
-/
def check_cb302f924219_4 : Rule := ⟨.encourage, "", none, "健康适龄的国家工作人员、现役军人、高等学校在校学生每两年献血一次以上"⟩
theorem rule_cb302f924219_4 (e : Evidence) (c : Claim) :
    review check_cb302f924219_4 e c = .matchesText ↔ applies check_cb302f924219_4 e c :=
  matches_iff check_cb302f924219_4 e c
example : tests check_cb302f924219_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第五条（节选）　鼓励国家机关、社会团体、企业事业单位以及其他组织建立献血志愿服务组织。
鼓励事项
-/
def check_cb302f924219_5 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企业事业单位以及其他组织建立献血志愿服务组织"⟩
theorem rule_cb302f924219_5 (e : Evidence) (c : Claim) :
    review check_cb302f924219_5 e c = .matchesText ↔ applies check_cb302f924219_5 e c :=
  matches_iff check_cb302f924219_5 e c
example : tests check_cb302f924219_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十三条（节选）　鼓励县级以上红十字会与捐赠人共同发起设立不具有法人资格的专项公益基金。
鼓励事项
-/
def check_47495c5b81e5_13 : Rule := ⟨.encourage, "", none, "县级以上红十字会与捐赠人共同发起设立不具有法人资格的专项公益基金"⟩
theorem rule_47495c5b81e5_13 (e : Evidence) (c : Claim) :
    review check_47495c5b81e5_13 e c = .matchesText ↔ applies check_47495c5b81e5_13 e c :=
  matches_iff check_47495c5b81e5_13 e c
example : tests check_47495c5b81e5_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第五条（节选）　鼓励、支持研究、开发和利用新能源、可再生能源。
鼓励与支持事项
-/
def check_c7cf16e358ea_5 : Rule := ⟨.both, "", none, "研究、开发和利用新能源、可再生能源"⟩
theorem rule_c7cf16e358ea_5 (e : Evidence) (c : Claim) :
    review check_c7cf16e358ea_5 e c = .matchesText ↔ applies check_c7cf16e358ea_5 e c :=
  matches_iff check_c7cf16e358ea_5 e c
example : tests check_c7cf16e358ea_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第三十三条（节选）　鼓励销售、使用节能环保型汽车和清洁能源汽车；
鼓励事项
-/
def check_c7cf16e358ea_33 : Rule := ⟨.encourage, "", none, "销售、使用节能环保型汽车和清洁能源汽车"⟩
theorem rule_c7cf16e358ea_33 (e : Evidence) (c : Claim) :
    review check_c7cf16e358ea_33 e c = .matchesText ↔ applies check_c7cf16e358ea_33 e c :=
  matches_iff check_c7cf16e358ea_33 e c
example : tests check_c7cf16e358ea_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第四十五条（节选）　支持企业开展节能产品认证。
支持事项
-/
def check_c7cf16e358ea_45 : Rule := ⟨.support, "", none, "企业开展节能产品认证"⟩
theorem rule_c7cf16e358ea_45 (e : Evidence) (c : Claim) :
    review check_c7cf16e358ea_45 e c = .matchesText ↔ applies check_c7cf16e358ea_45 e c :=
  matches_iff check_c7cf16e358ea_45 e c
example : tests check_c7cf16e358ea_45 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十二条（节选）　支持高等学校师范类专业开设家庭教育指导课程。
支持事项
-/
def check_640598eb8fb8_32 : Rule := ⟨.support, "", none, "高等学校师范类专业开设家庭教育指导课程"⟩
theorem rule_640598eb8fb8_32 (e : Evidence) (c : Claim) :
    review check_640598eb8fb8_32 e c = .matchesText ↔ applies check_640598eb8fb8_32 e c :=
  matches_iff check_640598eb8fb8_32 e c
example : tests check_640598eb8fb8_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十三条（节选）　鼓励面向社会和本单位职工开展家庭教育指导服务。
鼓励事项
-/
def check_640598eb8fb8_33 : Rule := ⟨.encourage, "", none, "面向社会和本单位职工开展家庭教育指导服务"⟩
theorem rule_640598eb8fb8_33 (e : Evidence) (c : Claim) :
    review check_640598eb8fb8_33 e c = .matchesText ↔ applies check_640598eb8fb8_33 e c :=
  matches_iff check_640598eb8fb8_33 e c
example : tests check_640598eb8fb8_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第四十二条（节选）　鼓励和支持企业事业单位、社会组织、社会工作者、志愿者等参与学校、社区等单位依法组织开展的公益性家庭教育指导服务。
鼓励与支持事项
-/
def check_640598eb8fb8_42 : Rule := ⟨.both, "", none, "企业事业单位、社会组织、社会工作者、志愿者等参与学校、社区等单位依法组织开展的公益性家庭教育指导服务"⟩
theorem rule_640598eb8fb8_42 (e : Evidence) (c : Claim) :
    review check_640598eb8fb8_42 e c = .matchesText ↔ applies check_640598eb8fb8_42 e c :=
  matches_iff check_640598eb8fb8_42 e c
example : tests check_640598eb8fb8_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第二十二条（节选）　鼓励旅游经营者利用特色小镇、民族村寨、传统村落等资源开发观光、民俗、休闲等乡村旅游项目。
鼓励事项
-/
def check_6b7d01b36648_22 : Rule := ⟨.encourage, "", none, "旅游经营者利用特色小镇、民族村寨、传统村落等资源开发观光、民俗、休闲等乡村旅游项目"⟩
theorem rule_6b7d01b36648_22 (e : Evidence) (c : Claim) :
    review check_6b7d01b36648_22 e c = .matchesText ↔ applies check_6b7d01b36648_22 e c :=
  matches_iff check_6b7d01b36648_22 e c
example : tests check_6b7d01b36648_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三十五条（节选）　鼓励和支持有条件的未成年人救助保护机构、儿童福利机构、残疾儿童康复机构开展留守未成年人、困境未成年人、残疾未成年人、孤独症未成年人等的临时照料、康复训练、特殊教育等服务。
鼓励与支持事项
-/
def check_d6fcc620bbf9_35 : Rule := ⟨.both, "", some "有条件的", "未成年人救助保护机构、儿童福利机构、残疾儿童康复机构开展留守未成年人、困境未成年人、残疾未成年人、孤独症未成年人等的临时照料、康复训练、特殊教育等服务"⟩
theorem rule_d6fcc620bbf9_35 (e : Evidence) (c : Claim) :
    review check_d6fcc620bbf9_35 e c = .matchesText ↔ applies check_d6fcc620bbf9_35 e c :=
  matches_iff check_d6fcc620bbf9_35 e c
example : tests check_d6fcc620bbf9_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十五条（节选）　鼓励枸杞生产经营者按照枸杞有机栽培基地建设技术规程开展标准化种植。
鼓励事项
-/
def check_bc22e5c01edd_15 : Rule := ⟨.encourage, "", none, "枸杞生产经营者按照枸杞有机栽培基地建设技术规程开展标准化种植"⟩
theorem rule_bc22e5c01edd_15 (e : Evidence) (c : Claim) :
    review check_bc22e5c01edd_15 e c = .matchesText ↔ applies check_bc22e5c01edd_15 e c :=
  matches_iff check_bc22e5c01edd_15 e c
example : tests check_bc22e5c01edd_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第二十一条（节选）　鼓励行业协会、企业制定团体标准、企业标准。
鼓励事项
-/
def check_bc22e5c01edd_21 : Rule := ⟨.encourage, "", none, "行业协会、企业制定团体标准、企业标准"⟩
theorem rule_bc22e5c01edd_21 (e : Evidence) (c : Claim) :
    review check_bc22e5c01edd_21 e c = .matchesText ↔ applies check_bc22e5c01edd_21 e c :=
  matches_iff check_bc22e5c01edd_21 e c
example : tests check_bc22e5c01edd_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第二十六条（节选）　鼓励和支持产业联盟、行业协会商会、企业等共建区域公用品牌。
鼓励与支持事项
-/
def check_bc22e5c01edd_26 : Rule := ⟨.both, "", none, "产业联盟、行业协会商会、企业等共建区域公用品牌"⟩
theorem rule_bc22e5c01edd_26 (e : Evidence) (c : Claim) :
    review check_bc22e5c01edd_26 e c = .matchesText ↔ applies check_bc22e5c01edd_26 e c :=
  matches_iff check_bc22e5c01edd_26 e c
example : tests check_bc22e5c01edd_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十二条（节选）　鼓励和支持社会资本参与枸杞产业发展。
鼓励与支持事项
-/
def check_bc22e5c01edd_32 : Rule := ⟨.both, "", none, "社会资本参与枸杞产业发展"⟩
theorem rule_bc22e5c01edd_32 (e : Evidence) (c : Claim) :
    review check_bc22e5c01edd_32 e c = .matchesText ↔ applies check_bc22e5c01edd_32 e c :=
  matches_iff check_bc22e5c01edd_32 e c
example : tests check_bc22e5c01edd_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第十九条（节选）　鼓励社会力量举办残疾人特殊教育学校或者捐资助学。
鼓励事项
-/
def check_73df013f4bfe_19 : Rule := ⟨.encourage, "", none, "社会力量举办残疾人特殊教育学校或者捐资助学"⟩
theorem rule_73df013f4bfe_19 (e : Evidence) (c : Claim) :
    review check_73df013f4bfe_19 e c = .matchesText ↔ applies check_73df013f4bfe_19 e c :=
  matches_iff check_73df013f4bfe_19 e c
example : tests check_73df013f4bfe_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第十八条（节选）　支持通用机场开展农业、工业、气象探测、环境监测等生产类通用航空服务。
支持事项
-/
def check_a87929740bc3_18 : Rule := ⟨.support, "", none, "通用机场开展农业、工业、气象探测、环境监测等生产类通用航空服务"⟩
theorem rule_a87929740bc3_18 (e : Evidence) (c : Claim) :
    review check_a87929740bc3_18 e c = .matchesText ↔ applies check_a87929740bc3_18 e c :=
  matches_iff check_a87929740bc3_18 e c
example : tests check_a87929740bc3_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第十条（节选）　鼓励单位和个人以捐赠、资助、宣传教育、志愿服务等形式参与湿地保护活动。
鼓励事项
-/
def check_5b2da4494e73_10 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、资助、宣传教育、志愿服务等形式参与湿地保护活动"⟩
theorem rule_5b2da4494e73_10 (e : Evidence) (c : Claim) :
    review check_5b2da4494e73_10 e c = .matchesText ↔ applies check_5b2da4494e73_10 e c :=
  matches_iff check_5b2da4494e73_10 e c
example : tests check_5b2da4494e73_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第三十一条（节选）　鼓励和支持当地居民通过共建共管、协议保护等方式参与湿地保护和利用活动。
鼓励与支持事项
-/
def check_5b2da4494e73_31 : Rule := ⟨.both, "", none, "当地居民通过共建共管、协议保护等方式参与湿地保护和利用活动"⟩
theorem rule_5b2da4494e73_31 (e : Evidence) (c : Claim) :
    review check_5b2da4494e73_31 e c = .matchesText ↔ applies check_5b2da4494e73_31 e c :=
  matches_iff check_5b2da4494e73_31 e c
example : tests check_5b2da4494e73_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第五十九条（节选）　鼓励支持企业事业单位和其他生产经营者投保环境污染责任保险。
鼓励与支持事项
-/
def check_d11045ed66cf_59 : Rule := ⟨.both, "", none, "企业事业单位和其他生产经营者投保环境污染责任保险"⟩
theorem rule_d11045ed66cf_59 (e : Evidence) (c : Claim) :
    review check_d11045ed66cf_59 e c = .matchesText ↔ applies check_d11045ed66cf_59 e c :=
  matches_iff check_d11045ed66cf_59 e c
example : tests check_d11045ed66cf_59 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第九条（节选）　各级人民政府鼓励民间资本按照国家有关规定参与电信设施的建设和保护。
鼓励事项
-/
def check_78c568db1442_9 : Rule := ⟨.encourage, "各级人民政府", none, "民间资本按照国家有关规定参与电信设施的建设和保护"⟩
theorem rule_78c568db1442_9 (e : Evidence) (c : Claim) :
    review check_78c568db1442_9 e c = .matchesText ↔ applies check_78c568db1442_9 e c :=
  matches_iff check_78c568db1442_9 e c
example : tests check_78c568db1442_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第十八条（节选）　鼓励影视生产、发行和放映单位制作、发行和放映社会科学普及影视作品。
鼓励事项
-/
def check_5d4de8d3b67a_18 : Rule := ⟨.encourage, "", none, "影视生产、发行和放映单位制作、发行和放映社会科学普及影视作品"⟩
theorem rule_5d4de8d3b67a_18 (e : Evidence) (c : Claim) :
    review check_5d4de8d3b67a_18 e c = .matchesText ↔ applies check_5d4de8d3b67a_18 e c :=
  matches_iff check_5d4de8d3b67a_18 e c
example : tests check_5d4de8d3b67a_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第二十二条（节选）　鼓励金融机构、科技中介服务机构、农牧业技术推广机构、自然科学和社会科学类社会团体参与产学研合作。
鼓励事项
-/
def check_522700cae99f_22 : Rule := ⟨.encourage, "", none, "金融机构、科技中介服务机构、农牧业技术推广机构、自然科学和社会科学类社会团体参与产学研合作"⟩
theorem rule_522700cae99f_22 (e : Evidence) (c : Claim) :
    review check_522700cae99f_22 e c = .matchesText ↔ applies check_522700cae99f_22 e c :=
  matches_iff check_522700cae99f_22 e c
example : tests check_522700cae99f_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第二十三条（节选）　鼓励支持企业与科学技术研究开发机构、高等院校共建博士后科研工作站或者博士后科研流动站。
鼓励与支持事项
-/
def check_522700cae99f_23 : Rule := ⟨.both, "", none, "企业与科学技术研究开发机构、高等院校共建博士后科研工作站或者博士后科研流动站"⟩
theorem rule_522700cae99f_23 (e : Evidence) (c : Claim) :
    review check_522700cae99f_23 e c = .matchesText ↔ applies check_522700cae99f_23 e c :=
  matches_iff check_522700cae99f_23 e c
example : tests check_522700cae99f_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第三十七条（节选）　鼓励科学技术研究开发机构向社会提供公益性或者非营利性服务。
鼓励事项
-/
def check_522700cae99f_37 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构向社会提供公益性或者非营利性服务"⟩
theorem rule_522700cae99f_37 (e : Evidence) (c : Claim) :
    review check_522700cae99f_37 e c = .matchesText ↔ applies check_522700cae99f_37 e c :=
  matches_iff check_522700cae99f_37 e c
example : tests check_522700cae99f_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第四十二条（节选）　鼓励科学技术人员创办、领办企业。
鼓励事项
-/
def check_522700cae99f_42 : Rule := ⟨.encourage, "", none, "科学技术人员创办、领办企业"⟩
theorem rule_522700cae99f_42 (e : Evidence) (c : Claim) :
    review check_522700cae99f_42 e c = .matchesText ↔ applies check_522700cae99f_42 e c :=
  matches_iff check_522700cae99f_42 e c
example : tests check_522700cae99f_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第四十四条（节选）　鼓励科学技术人员自由探索、勇于承担风险。
鼓励事项
-/
def check_522700cae99f_44 : Rule := ⟨.encourage, "", none, "科学技术人员自由探索、勇于承担风险"⟩
theorem rule_522700cae99f_44 (e : Evidence) (c : Claim) :
    review check_522700cae99f_44 e c = .matchesText ↔ applies check_522700cae99f_44 e c :=
  matches_iff check_522700cae99f_44 e c
example : tests check_522700cae99f_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第二十九条（节选）　支持农村、社区利用闲置公共服务设施改建农村互助幸福院和社区老年人日间照料中心等养老服务设施。
支持事项
-/
def check_c62b7ada4f1a_29 : Rule := ⟨.support, "", none, "农村、社区利用闲置公共服务设施改建农村互助幸福院和社区老年人日间照料中心等养老服务设施"⟩
theorem rule_c62b7ada4f1a_29 (e : Evidence) (c : Claim) :
    review check_c62b7ada4f1a_29 e c = .matchesText ↔ applies check_c62b7ada4f1a_29 e c :=
  matches_iff check_c62b7ada4f1a_29 e c
example : tests check_c62b7ada4f1a_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第三十三条（节选）　鼓励农牧民对未达到抗震设防要求的已有住宅进行抗震加固。
鼓励事项
-/
def check_53400582515a_33 : Rule := ⟨.encourage, "", none, "农牧民对未达到抗震设防要求的已有住宅进行抗震加固"⟩
theorem rule_53400582515a_33 (e : Evidence) (c : Claim) :
    review check_53400582515a_33 e c = .matchesText ↔ applies check_53400582515a_33 e c :=
  matches_iff check_53400582515a_33 e c
example : tests check_53400582515a_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第十条（节选）　鼓励和支持公民、法人和其他组织依法参与非物质文化遗产保护、保存、宣传及开发利用工作。
鼓励与支持事项
-/
def check_5c83bb455641_10 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法参与非物质文化遗产保护、保存、宣传及开发利用工作"⟩
theorem rule_5c83bb455641_10 (e : Evidence) (c : Claim) :
    review check_5c83bb455641_10 e c = .matchesText ↔ applies check_5c83bb455641_10 e c :=
  matches_iff check_5c83bb455641_10 e c
example : tests check_5c83bb455641_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第三十六条（节选）　鼓励支持项目保护单位和代表性传承人参与高等院校、中等职业学校、科研机构开展的非物质文化遗产教学科研活动。
鼓励与支持事项
-/
def check_5c83bb455641_36 : Rule := ⟨.both, "", none, "项目保护单位和代表性传承人参与高等院校、中等职业学校、科研机构开展的非物质文化遗产教学科研活动"⟩
theorem rule_5c83bb455641_36 (e : Evidence) (c : Claim) :
    review check_5c83bb455641_36 e c = .matchesText ↔ applies check_5c83bb455641_36 e c :=
  matches_iff check_5c83bb455641_36 e c
example : tests check_5c83bb455641_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
