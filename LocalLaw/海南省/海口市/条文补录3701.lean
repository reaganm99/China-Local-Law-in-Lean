import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第四十二条（节选）　拟提请市人大常委会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前，市人大常委会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_8857ef91bd5b_42 : Rule := ⟨"拟提请市人大常委会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "市人大常委会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_8857ef91bd5b_42 (e : Evidence) :
    favorable (review check_8857ef91bd5b_42 e) ↔ supported check_8857ef91bd5b_42 e :=
  review_iff check_8857ef91bd5b_42 e
example : tests check_8857ef91bd5b_42 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第六十五条（节选）　修改的城乡规划在报批前，应当依照本条例第二十四条、第二十五条规定的程序予以公告和审查。
事前履责分支核对
-/
def check_bfbbf9ab7d58_65 : Rule := ⟨"修改的城乡规划在报批前", .before, "", .duty, "依照本条例第二十四条、第二十五条规定的程序予以公告和审查"⟩
theorem rule_bfbbf9ab7d58_65 (e : Evidence) :
    favorable (review check_bfbbf9ab7d58_65 e) ↔ supported check_bfbbf9ab7d58_65 e :=
  review_iff check_bfbbf9ab7d58_65 e
example : tests check_bfbbf9ab7d58_65 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第十四条（节选）　综合执法部门在查处违法行为时，应当全面、客观、公正地进行调查、取证，依法进行综合执法活动。
当时履责分支核对
-/
def check_d98fb19957b8_14 : Rule := ⟨"综合执法部门在查处违法行为时", .atEvent, "", .duty, "全面、客观、公正地进行调查、取证，依法进行综合执法活动"⟩
theorem rule_d98fb19957b8_14 (e : Evidence) :
    favorable (review check_d98fb19957b8_14 e) ↔ supported check_d98fb19957b8_14 e :=
  review_iff check_d98fb19957b8_14 e
example : tests check_d98fb19957b8_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第十二条（节选）　市、区规划行政主管部门在组织编制城市控制性详细规划时，应当根据国土空间总体规划，按照不同用地的类别，规定绿地率控制指标。
当时履责分支核对
-/
def check_3b0caa63b752_12 : Rule := ⟨"市、区规划行政主管部门在组织编制城市控制性详细规划时", .atEvent, "", .duty, "根据国土空间总体规划，按照不同用地的类别，规定绿地率控制指标"⟩
theorem rule_3b0caa63b752_12 (e : Evidence) :
    favorable (review check_3b0caa63b752_12 e) ↔ supported check_3b0caa63b752_12 e :=
  review_iff check_3b0caa63b752_12 e
example : tests check_3b0caa63b752_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第十六条（节选）　建设单位在施工前未事先通知管廊管线产权单位或者行业（专业）部门，造成地下管廊管线损坏的，应当依法承担相关责任。
条件履责分支核对
-/
def check_49e1a0e23cd7_16 : Rule := ⟨"建设单位在施工前未事先通知管廊管线产权单位或者行业（专业）部门，造成地下管廊管线损坏的", .caseFact, "", .duty, "依法承担相关责任"⟩
theorem rule_49e1a0e23cd7_16 (e : Evidence) :
    favorable (review check_49e1a0e23cd7_16 e) ↔ supported check_49e1a0e23cd7_16 e :=
  review_iff check_49e1a0e23cd7_16 e
example : tests check_49e1a0e23cd7_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第十二条（节选）　电梯机房设置在顶层或者屋顶，通风散热条件无法满足电梯安全运行需要的，电梯使用管理单位应当在电梯机房安装空气调节器或者采取其他通风散热措施。
条件履责分支核对
-/
def check_fd313632330b_12 : Rule := ⟨"电梯机房设置在顶层或者屋顶，通风散热条件无法满足电梯安全运行需要的", .caseFact, "电梯使用管理单位", .duty, "在电梯机房安装空气调节器或者采取其他通风散热措施"⟩
theorem rule_fd313632330b_12 (e : Evidence) :
    favorable (review check_fd313632330b_12 e) ↔ supported check_fd313632330b_12 e :=
  review_iff check_fd313632330b_12 e
example : tests check_fd313632330b_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第十一条（节选）　本办法施行前已租用、借用房屋作为社区居委会服务场所的，其房屋属行政事业单位国有房产的，原租、借单位应当继续予以优先租、借，并优惠或者免收租金；
条件履责分支核对
-/
def check_55762765ede7_11 : Rule := ⟨"本办法施行前已租用、借用房屋作为社区居委会服务场所的，其房屋属行政事业单位国有房产的", .caseFact, "原租、借单位", .duty, "继续予以优先租、借，并优惠或者免收租金"⟩
theorem rule_55762765ede7_11 (e : Evidence) :
    favorable (review check_55762765ede7_11 e) ↔ supported check_55762765ede7_11 e :=
  review_iff check_55762765ede7_11 e
example : tests check_55762765ede7_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
