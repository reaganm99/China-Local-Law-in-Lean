import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第十五条（节选）　政府投资建设公共停车场的，应当按照停车设施建设标准和设计规范进行建设，验收合格后交付使用，纳入城市管理执法部门监督管理。
条件履责分支核对
-/
def check_e7e4a3396f0b_15 : Rule := ⟨"政府投资建设公共停车场的", .caseFact, "", .duty, "按照停车设施建设标准和设计规范进行建设，验收合格后交付使用，纳入城市管理执法部门监督管理"⟩
theorem rule_e7e4a3396f0b_15 (e : Evidence) :
    favorable (review check_e7e4a3396f0b_15 e) ↔ supported check_e7e4a3396f0b_15 e :=
  review_iff check_e7e4a3396f0b_15 e
example : tests check_e7e4a3396f0b_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第二十五条（节选）　养犬人放弃饲养犬只或者因不符合条件无法办理养犬登记的，应当将犬只妥善处置或者送至犬只收容留检场所，并承担相应费用。
条件履责分支核对
-/
def check_7050ce6b1e91_25 : Rule := ⟨"养犬人放弃饲养犬只或者因不符合条件无法办理养犬登记的", .caseFact, "", .duty, "将犬只妥善处置或者送至犬只收容留检场所，并承担相应费用"⟩
theorem rule_7050ce6b1e91_25 (e : Evidence) :
    favorable (review check_7050ce6b1e91_25 e) ↔ supported check_7050ce6b1e91_25 e :=
  review_iff check_7050ce6b1e91_25 e
example : tests check_7050ce6b1e91_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第二十八条（节选）　各级人民政府在制作地图、路标指引、命名道路、开发公众服务平台、建设公共交通站台、设计市政设施时，应当融入革命遗存元素，彰显革命传统精神。
当时履责分支核对
-/
def check_cf7f1cc76ff7_28 : Rule := ⟨"各级人民政府在制作地图、路标指引、命名道路、开发公众服务平台、建设公共交通站台、设计市政设施时", .atEvent, "", .duty, "融入革命遗存元素，彰显革命传统精神"⟩
theorem rule_cf7f1cc76ff7_28 (e : Evidence) :
    favorable (review check_cf7f1cc76ff7_28 e) ↔ supported check_cf7f1cc76ff7_28 e :=
  review_iff check_cf7f1cc76ff7_28 e
example : tests check_cf7f1cc76ff7_28 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第三十七条（节选）　市人民政府及其有关主管部门在编制涉及长湖流域保护和发展的相关规划时，应当加强与长湖流域相邻地区人民政府及其有关主管部门的沟通和协商，做好相关规划目标的协调统一和规划措施的相互衔接。
当时履责分支核对
-/
def check_da85bf6c716e_37 : Rule := ⟨"市人民政府及其有关主管部门在编制涉及长湖流域保护和发展的相关规划时", .atEvent, "", .duty, "加强与长湖流域相邻地区人民政府及其有关主管部门的沟通和协商，做好相关规划目标的协调统一和规划措施的相互衔接"⟩
theorem rule_da85bf6c716e_37 (e : Evidence) :
    favorable (review check_da85bf6c716e_37 e) ↔ supported check_da85bf6c716e_37 e :=
  review_iff check_da85bf6c716e_37 e
example : tests check_da85bf6c716e_37 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第十一条（节选）　市场监督管理部门在受理餐饮服务业市场主体登记、食品经营许可申请时，应当告知申请人选址要符合本条例第七条规定，并将登记、许可信息向生态环境主管部门、城市管理部门共享。
当时履责分支核对
-/
def check_de020c3de45f_11 : Rule := ⟨"市场监督管理部门在受理餐饮服务业市场主体登记、食品经营许可申请时", .atEvent, "", .duty, "告知申请人选址要符合本条例第七条规定，并将登记、许可信息向生态环境主管部门、城市管理部门共享"⟩
theorem rule_de020c3de45f_11 (e : Evidence) :
    favorable (review check_de020c3de45f_11 e) ↔ supported check_de020c3de45f_11 e :=
  review_iff check_de020c3de45f_11 e
example : tests check_de020c3de45f_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
