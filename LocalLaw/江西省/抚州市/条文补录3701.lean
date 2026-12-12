import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第三十三条（节选）　经书面催缴，业主逾期不交纳物业服务费用的，物业服务企业可以请求街道办事处或者乡镇人民政府、居（村）民委员会组织调解，按照约定申请仲裁，或者依法提起民事诉讼。
条件授权分支核对
-/
def check_2b54dc849111_33 : Rule := ⟨"经书面催缴，业主逾期不交纳物业服务费用的", .caseFact, "物业服务企业", .permission, "请求街道办事处或者乡镇人民政府、居（村）民委员会组织调解，按照约定申请仲裁，或者依法提起民事诉讼"⟩
theorem rule_2b54dc849111_33 (e : Evidence) :
    favorable (review check_2b54dc849111_33 e) ↔ supported check_2b54dc849111_33 e :=
  review_iff check_2b54dc849111_33 e
example : tests check_2b54dc849111_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第十九条（节选）　地下管线工程施工完成后，建设单位应当检测管线安装质量，确保达到国家有关标准、规范要求。
事后履责分支核对
-/
def check_d8dcdb765c55_19 : Rule := ⟨"地下管线工程施工完成后", .after, "建设单位", .duty, "检测管线安装质量，确保达到国家有关标准、规范要求"⟩
theorem rule_d8dcdb765c55_19 (e : Evidence) :
    favorable (review check_d8dcdb765c55_19 e) ↔ supported check_d8dcdb765c55_19 e :=
  review_iff check_d8dcdb765c55_19 e
example : tests check_d8dcdb765c55_19 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第二十八条（节选）　调整事项较为单一或者部分修改的法规案、废止法规案，各方面意见比较一致的，可以经一次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_69034bfeb53f_28 : Rule := ⟨"调整事项较为单一或者部分修改的法规案、废止法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议后交付表决"⟩
theorem rule_69034bfeb53f_28 (e : Evidence) :
    favorable (review check_69034bfeb53f_28 e) ↔ supported check_69034bfeb53f_28 e :=
  review_iff check_69034bfeb53f_28 e
example : tests check_69034bfeb53f_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第四十九条（节选）　省人民代表大会常务委员会审议报请批准的本市法规或者法规解释时，市人民代表大会常务委员会应当派人列席省人民代表大会常务委员会会议听取意见，回答询问。
当时履责分支核对
-/
def check_69034bfeb53f_49 : Rule := ⟨"省人民代表大会常务委员会审议报请批准的本市法规或者法规解释时", .atEvent, "市人民代表大会常务委员会", .duty, "派人列席省人民代表大会常务委员会会议听取意见，回答询问"⟩
theorem rule_69034bfeb53f_49 (e : Evidence) :
    favorable (review check_69034bfeb53f_49 e) ↔ supported check_69034bfeb53f_49 e :=
  review_iff check_69034bfeb53f_49 e
example : tests check_69034bfeb53f_49 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
