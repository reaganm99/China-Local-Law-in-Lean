import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第二十条（节选）　矿山生态修复工程验收后，矿产资源开发企业或者项目承担单位应当建立管护制度，承担为期两年的后期管护责任。
事后履责分支核对
-/
def check_01f1c77c94f8_20 : Rule := ⟨"矿山生态修复工程验收后", .after, "矿产资源开发企业或者项目承担单位", .duty, "建立管护制度，承担为期两年的后期管护责任"⟩
theorem rule_01f1c77c94f8_20 (e : Evidence) :
    favorable (review check_01f1c77c94f8_20 e) ↔ supported check_01f1c77c94f8_20 e :=
  review_iff check_01f1c77c94f8_20 e
example : tests check_01f1c77c94f8_20 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第十五条（节选）　市人民代表大会及其常务委员会、市人民政府制定涉及卫河保护的地方性法规、政府规章时，应当加强与焦作市、鹤壁市、安阳市、濮阳市在立项、起草和实施等环节的沟通协调，为卫河流域协同保护提供法治保障。
当时履责分支核对
-/
def check_83843349cb10_15 : Rule := ⟨"市人民代表大会及其常务委员会、市人民政府制定涉及卫河保护的地方性法规、政府规章时", .atEvent, "", .duty, "加强与焦作市、鹤壁市、安阳市、濮阳市在立项、起草和实施等环节的沟通协调，为卫河流域协同保护提供法治保障"⟩
theorem rule_83843349cb10_15 (e : Evidence) :
    favorable (review check_83843349cb10_15 e) ↔ supported check_83843349cb10_15 e :=
  review_iff check_83843349cb10_15 e
example : tests check_83843349cb10_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第十八条（节选）　居住区附属绿化工程验收合格后，建设单位应当制作绿地平面图标牌，在居住区的显著位置进行公示。
事后履责分支核对
-/
def check_bb090d543ca6_18 : Rule := ⟨"居住区附属绿化工程验收合格后", .after, "建设单位", .duty, "制作绿地平面图标牌，在居住区的显著位置进行公示"⟩
theorem rule_bb090d543ca6_18 (e : Evidence) :
    favorable (review check_bb090d543ca6_18 e) ↔ supported check_bb090d543ca6_18 e :=
  review_iff check_bb090d543ca6_18 e
example : tests check_bb090d543ca6_18 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第三十条（节选）　城乡道路上违法设置固定障碍物影响消防车正常通行的，管理单位应当予以整改，确保畅通。
条件履责分支核对
-/
def check_589576e42ca4_30 : Rule := ⟨"城乡道路上违法设置固定障碍物影响消防车正常通行的", .caseFact, "管理单位", .duty, "予以整改，确保畅通"⟩
theorem rule_589576e42ca4_30 (e : Evidence) :
    favorable (review check_589576e42ca4_30 e) ↔ supported check_589576e42ca4_30 e :=
  review_iff check_589576e42ca4_30 e
example : tests check_589576e42ca4_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第十八条（节选）　供热价格确需调整的，发展改革部门应当会同集中供热主管部门，采取听证会的形式征求热用户、热经营企业、热生产企业等方面的意见，提出调整方案报本级人民政府批准后公布实施。
条件履责分支核对
-/
def check_31d9dd2d0ee7_18 : Rule := ⟨"供热价格确需调整的", .caseFact, "发展改革部门", .duty, "会同集中供热主管部门，采取听证会的形式征求热用户、热经营企业、热生产企业等方面的意见，提出调整方案报本级人民政府批准后公布实施"⟩
theorem rule_31d9dd2d0ee7_18 (e : Evidence) :
    favorable (review check_31d9dd2d0ee7_18 e) ↔ supported check_31d9dd2d0ee7_18 e :=
  review_iff check_31d9dd2d0ee7_18 e
example : tests check_31d9dd2d0ee7_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
