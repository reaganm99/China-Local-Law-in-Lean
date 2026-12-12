import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第二十二条（节选）　中小学校、幼儿园建设需要缴纳的行政事业性收费、服务性收费和政府性基金项目，国家、省规定予以减免的，应当予以减免；
条件履责分支核对
-/
def check_582952536ed1_22 : Rule := ⟨"中小学校、幼儿园建设需要缴纳的行政事业性收费、服务性收费和政府性基金项目，国家、省规定予以减免的", .caseFact, "", .duty, "予以减免"⟩
theorem rule_582952536ed1_22 (e : Evidence) :
    favorable (review check_582952536ed1_22 e) ↔ supported check_582952536ed1_22 e :=
  review_iff check_582952536ed1_22 e
example : tests check_582952536ed1_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第二十二条（节选）　在其他区域进行露天烧烤经营的，应当使用无烟烧烤炉具或者油烟净化设施，保持市容和环境卫生整洁。
条件履责分支核对
-/
def check_b10c271d7b12_22 : Rule := ⟨"在其他区域进行露天烧烤经营的", .caseFact, "", .duty, "使用无烟烧烤炉具或者油烟净化设施，保持市容和环境卫生整洁"⟩
theorem rule_b10c271d7b12_22 (e : Evidence) :
    favorable (review check_b10c271d7b12_22 e) ↔ supported check_b10c271d7b12_22 e :=
  review_iff check_b10c271d7b12_22 e
example : tests check_b10c271d7b12_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第二十八条（节选）　原物业服务人在约定时间内拒不退出物业管理区域或者不履行交接义务的，业主委员会可以向街道办事处、乡镇人民政府、物业管理主管部门报告，或者依法向人民法院提起诉讼。
条件授权分支核对
-/
def check_4a578a5cf8b0_28 : Rule := ⟨"原物业服务人在约定时间内拒不退出物业管理区域或者不履行交接义务的", .caseFact, "业主委员会", .permission, "向街道办事处、乡镇人民政府、物业管理主管部门报告，或者依法向人民法院提起诉讼"⟩
theorem rule_4a578a5cf8b0_28 (e : Evidence) :
    favorable (review check_4a578a5cf8b0_28 e) ↔ supported check_4a578a5cf8b0_28 e :=
  review_iff check_4a578a5cf8b0_28 e
example : tests check_4a578a5cf8b0_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
