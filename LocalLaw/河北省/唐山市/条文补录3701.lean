import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第十五条（节选）　县级人民政府交通运输主管部门对农村公路建设项目兼有城市道路功能的，应当结合城市道路的功能、标准、非机动车和行人的通行需求、路灯照明等市政配套设施，合理确定路基标高、路幅布置等建设方案，做好农村公路与城市道路的有效衔接。
条件履责分支核对
-/
def check_ac3e881e7463_15 : Rule := ⟨"县级人民政府交通运输主管部门对农村公路建设项目兼有城市道路功能的", .caseFact, "", .duty, "结合城市道路的功能、标准、非机动车和行人的通行需求、路灯照明等市政配套设施，合理确定路基标高、路幅布置等建设方案，做好农村公路与城市道路的有效衔接"⟩
theorem rule_ac3e881e7463_15 (e : Evidence) :
    favorable (review check_ac3e881e7463_15 e) ↔ supported check_ac3e881e7463_15 e :=
  review_iff check_ac3e881e7463_15 e
example : tests check_ac3e881e7463_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第九条（节选）　地名依法命名后，因行政区划变更、城乡建设、自然变化等原因导致地名名实不符的，应当及时更名。
条件履责分支核对
-/
def check_314aa3062457_9 : Rule := ⟨"地名依法命名后，因行政区划变更、城乡建设、自然变化等原因导致地名名实不符的", .caseFact, "", .duty, "及时更名"⟩
theorem rule_314aa3062457_9 (e : Evidence) :
    favorable (review check_314aa3062457_9 e) ↔ supported check_314aa3062457_9 e :=
  review_iff check_314aa3062457_9 e
example : tests check_314aa3062457_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三十三条（节选）　调整事项较为单一或者部分修改的法规议案以及法规废止案，或者法规议案在第一次审议时常委会组成人员认为法规草案基本成熟且各方面意见比较一致的，可以经一次常委会会议审议后交付表决。
条件授权分支核对
-/
def check_f42f8f9dbd44_33 : Rule := ⟨"调整事项较为单一或者部分修改的法规议案以及法规废止案，或者法规议案在第一次审议时常委会组成人员认为法规草案基本成熟且各方面意见比较一致的", .caseFact, "", .permission, "经一次常委会会议审议后交付表决"⟩
theorem rule_f42f8f9dbd44_33 (e : Evidence) :
    favorable (review check_f42f8f9dbd44_33 e) ↔ supported check_f42f8f9dbd44_33 e :=
  review_iff check_f42f8f9dbd44_33 e
example : tests check_f42f8f9dbd44_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第五十一条（节选）　在规划条件有效期内，国有土地使用权划拨、出让前，控制性详细规划经依法修改的，市、县（市）人民政府城乡规划主管部门应当重新确定规划条件，并及时通报本级人民政府土地主管部门。
条件履责分支核对
-/
def check_67ab0d795a1d_51 : Rule := ⟨"在规划条件有效期内，国有土地使用权划拨、出让前，控制性详细规划经依法修改的", .caseFact, "市、县（市）人民政府城乡规划主管部门", .duty, "重新确定规划条件，并及时通报本级人民政府土地主管部门"⟩
theorem rule_67ab0d795a1d_51 (e : Evidence) :
    favorable (review check_67ab0d795a1d_51 e) ↔ supported check_67ab0d795a1d_51 e :=
  review_iff check_67ab0d795a1d_51 e
example : tests check_67ab0d795a1d_51 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第三十六条（节选）　确需使用城市道路照明灯杆，架设其他线路的，应当征得市政工程设施主管部门同意。
条件履责分支核对
-/
def check_935e61382b9c_36 : Rule := ⟨"确需使用城市道路照明灯杆，架设其他线路的", .caseFact, "", .duty, "征得市政工程设施主管部门同意"⟩
theorem rule_935e61382b9c_36 (e : Evidence) :
    favorable (review check_935e61382b9c_36 e) ↔ supported check_935e61382b9c_36 e :=
  review_iff check_935e61382b9c_36 e
example : tests check_935e61382b9c_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第三十七条（节选）　因不可抗力致使树木严重危及城市照明设施安全运行的，城市照明设施维护单位可以采取紧急措施组织修剪，并及时报告城市园林绿化主管部门。
条件授权分支核对
-/
def check_935e61382b9c_37 : Rule := ⟨"因不可抗力致使树木严重危及城市照明设施安全运行的", .caseFact, "城市照明设施维护单位", .permission, "采取紧急措施组织修剪，并及时报告城市园林绿化主管部门"⟩
theorem rule_935e61382b9c_37 (e : Evidence) :
    favorable (review check_935e61382b9c_37 e) ↔ supported check_935e61382b9c_37 e :=
  review_iff check_935e61382b9c_37 e
example : tests check_935e61382b9c_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第二十四条（节选）　志愿服务对象为单位或者团体的，可以根据服务项目需要，对参加志愿服务的志愿者进行必要的专项服务培训，并提供必要的物质和安全、卫生等保障。
条件授权分支核对
-/
def check_871dc37d252a_24 : Rule := ⟨"志愿服务对象为单位或者团体的", .caseFact, "", .permission, "根据服务项目需要，对参加志愿服务的志愿者进行必要的专项服务培训，并提供必要的物质和安全、卫生等保障"⟩
theorem rule_871dc37d252a_24 (e : Evidence) :
    favorable (review check_871dc37d252a_24 e) ↔ supported check_871dc37d252a_24 e :=
  review_iff check_871dc37d252a_24 e
example : tests check_871dc37d252a_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第二十六条（节选）　房屋竣工验收合格，交付使用前，应当完成房屋建筑面积实测绘。
事前履责分支核对
-/
def check_988c0010ec3c_26 : Rule := ⟨"房屋竣工验收合格，交付使用前", .before, "", .duty, "完成房屋建筑面积实测绘"⟩
theorem rule_988c0010ec3c_26 (e : Evidence) :
    favorable (review check_988c0010ec3c_26 e) ↔ supported check_988c0010ec3c_26 e :=
  review_iff check_988c0010ec3c_26 e
example : tests check_988c0010ec3c_26 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第四十条（节选）　承租人在租赁期限内，将承租房屋转租给他人的，应当征得出租人书面同意，签订房屋租赁合同或者转租协议，并到房地产主管部门办理登记备案手续。
条件履责分支核对
-/
def check_988c0010ec3c_40 : Rule := ⟨"承租人在租赁期限内，将承租房屋转租给他人的", .caseFact, "", .duty, "征得出租人书面同意，签订房屋租赁合同或者转租协议，并到房地产主管部门办理登记备案手续"⟩
theorem rule_988c0010ec3c_40 (e : Evidence) :
    favorable (review check_988c0010ec3c_40 e) ↔ supported check_988c0010ec3c_40 e :=
  review_iff check_988c0010ec3c_40 e
example : tests check_988c0010ec3c_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第十条（节选）　在城市规划区内打井的，水行政主管部门在批准取水许可申请前，应当由城市建设行政主管部门按照城市规划进行审核并签署书面意见。
事前履责分支核对
-/
def check_1e9999bb8be1_10 : Rule := ⟨"在城市规划区内打井的，水行政主管部门在批准取水许可申请前", .before, "", .duty, "由城市建设行政主管部门按照城市规划进行审核并签署书面意见"⟩
theorem rule_1e9999bb8be1_10 (e : Evidence) :
    favorable (review check_1e9999bb8be1_10 e) ↔ supported check_1e9999bb8be1_10 e :=
  review_iff check_1e9999bb8be1_10 e
example : tests check_1e9999bb8be1_10 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第十一条（节选）　建设项目需要占用水利工程及其附属设施、有效灌溉面积、工程水源，或者造成水利工程设施损毁的，建设单位应当给予经济补偿或者修建与其效益相当的替代工程。
条件履责分支核对
-/
def check_1e9999bb8be1_11 : Rule := ⟨"建设项目需要占用水利工程及其附属设施、有效灌溉面积、工程水源，或者造成水利工程设施损毁的", .caseFact, "建设单位", .duty, "给予经济补偿或者修建与其效益相当的替代工程"⟩
theorem rule_1e9999bb8be1_11 (e : Evidence) :
    favorable (review check_1e9999bb8be1_11 e) ↔ supported check_1e9999bb8be1_11 e :=
  review_iff check_1e9999bb8be1_11 e
example : tests check_1e9999bb8be1_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第十二条（节选）　工程建设单位或者项目开发单位在进行施工或者开发建设前，应当制定相应的预防方案，采取必要的预防措施。
事前履责分支核对
-/
def check_931d96bd138a_12 : Rule := ⟨"工程建设单位或者项目开发单位在进行施工或者开发建设前", .before, "", .duty, "制定相应的预防方案，采取必要的预防措施"⟩
theorem rule_931d96bd138a_12 (e : Evidence) :
    favorable (review check_931d96bd138a_12 e) ↔ supported check_931d96bd138a_12 e :=
  review_iff check_931d96bd138a_12 e
example : tests check_931d96bd138a_12 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第二十四条（节选）　职工方提出或者答复工资集体协商要约确有困难的，上级工会可以代替本级工会提出要约或者作出答复。
条件授权分支核对
-/
def check_eebbfd0624f9_24 : Rule := ⟨"职工方提出或者答复工资集体协商要约确有困难的", .caseFact, "上级工会", .permission, "代替本级工会提出要约或者作出答复"⟩
theorem rule_eebbfd0624f9_24 (e : Evidence) :
    favorable (review check_eebbfd0624f9_24 e) ↔ supported check_eebbfd0624f9_24 e :=
  review_iff check_eebbfd0624f9_24 e
example : tests check_eebbfd0624f9_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第五十条（节选）　单位或者个人违反本条例规定，导致自然灾害影响扩大，给他人人身、财产造成损害的，应当依法承担民事责任。
条件履责分支核对
-/
def check_bd806be771ec_50 : Rule := ⟨"单位或者个人违反本条例规定，导致自然灾害影响扩大，给他人人身、财产造成损害的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_bd806be771ec_50 (e : Evidence) :
    favorable (review check_bd806be771ec_50 e) ↔ supported check_bd806be771ec_50 e :=
  review_iff check_bd806be771ec_50 e
example : tests check_bd806be771ec_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十八条（节选）　地震灾害发生后，地震发生地的市、县（市、区）人民政府应当按照国家规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作。
事后履责分支核对
-/
def check_514c960d3cd1_38 : Rule := ⟨"地震灾害发生后", .after, "地震发生地的市、县（市、区）人民政府", .duty, "按照国家规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作"⟩
theorem rule_514c960d3cd1_38 (e : Evidence) :
    favorable (review check_514c960d3cd1_38 e) ↔ supported check_514c960d3cd1_38 e :=
  review_iff check_514c960d3cd1_38 e
example : tests check_514c960d3cd1_38 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四十二条（节选）　刑满释放的未成年人，没有父母或者其他监护人、无法查明其父母或者其他监护人的，原执行机关应当及时与未成年人住所地或者户籍所在地的民政部门或者乡镇人民政府、街道办事处取得联系，对未成年人进行妥善安置。
条件履责分支核对
-/
def check_81ba530044de_42 : Rule := ⟨"刑满释放的未成年人，没有父母或者其他监护人、无法查明其父母或者其他监护人的", .caseFact, "原执行机关", .duty, "及时与未成年人住所地或者户籍所在地的民政部门或者乡镇人民政府、街道办事处取得联系，对未成年人进行妥善安置"⟩
theorem rule_81ba530044de_42 (e : Evidence) :
    favorable (review check_81ba530044de_42 e) ↔ supported check_81ba530044de_42 e :=
  review_iff check_81ba530044de_42 e
example : tests check_81ba530044de_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
