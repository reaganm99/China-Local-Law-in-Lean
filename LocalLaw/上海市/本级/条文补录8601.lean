import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七十九条（节选）　本市各级人民政府及其有关部门制定与企业等经营主体生产经营活动密切相关的政策措施，应当留出必要的适应调整期，但涉及国家安全和公布后不立即施行将有碍施行的除外。
义务事项明示除外核对
-/
def check_9f983cac7d49_79 : Rule :=
  ⟨"本市各级人民政府及其有关部门制定与企业等经营主体生产经营活动密切相关的政策措施，", .duty, "留出必要的适应调整期", "涉及国家安全和公布后不立即施行将有碍施行的"⟩
theorem rule_9f983cac7d49_79 (e : Evidence) :
    (review check_9f983cac7d49_79 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9f983cac7d49_79.exception = .yes) ∧
    (review check_9f983cac7d49_79 e = ordinary check_9f983cac7d49_79.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9f983cac7d49_79.exception = .no ∧ e.happened check_9f983cac7d49_79.action = .yes) :=
  ⟨exception_iff check_9f983cac7d49_79 e, main_iff check_9f983cac7d49_79 e⟩
example : tests check_9f983cac7d49_79 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第九条（节选）　除法律、法规另有规定或者供用电合同另有约定外，供电企业不得擅自采取限电、停电措施。
禁止事项明示除外核对
-/
def check_bcdf40d25b74_9 : Rule :=
  ⟨"供电企业", .ban, "擅自采取限电、停电措施", "法律、法规另有规定或者供用电合同另有约定"⟩
theorem rule_bcdf40d25b74_9 (e : Evidence) :
    (review check_bcdf40d25b74_9 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_bcdf40d25b74_9.exception = .yes) ∧
    (review check_bcdf40d25b74_9 e = ordinary check_bcdf40d25b74_9.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_bcdf40d25b74_9.exception = .no ∧ e.happened check_bcdf40d25b74_9.action = .yes) :=
  ⟨exception_iff check_bcdf40d25b74_9 e, main_iff check_bcdf40d25b74_9 e⟩
example : tests check_bcdf40d25b74_9 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第三十六条（节选）　除公路防护和养护需要以外，禁止在公路两侧的建筑控制区内修建建筑物或者地面构筑物；
禁止事项明示除外核对
-/
def check_a738fb39af4d_36 : Rule :=
  ⟨"", .ban, "在公路两侧的建筑控制区内修建建筑物或者地面构筑物", "公路防护和养护需要"⟩
theorem rule_a738fb39af4d_36 (e : Evidence) :
    (review check_a738fb39af4d_36 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a738fb39af4d_36.exception = .yes) ∧
    (review check_a738fb39af4d_36 e = ordinary check_a738fb39af4d_36.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a738fb39af4d_36.exception = .no ∧ e.happened check_a738fb39af4d_36.action = .yes) :=
  ⟨exception_iff check_a738fb39af4d_36 e, main_iff check_a738fb39af4d_36 e⟩
example : tests check_a738fb39af4d_36 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第六十条（节选）　在收费公路上行驶的机动车辆，应当按照规定交纳车辆通行费，但国家规定免费通行的除外。
义务事项明示除外核对
-/
def check_a738fb39af4d_60 : Rule :=
  ⟨"在收费公路上行驶的机动车辆，", .duty, "按照规定交纳车辆通行费", "国家规定免费通行的"⟩
theorem rule_a738fb39af4d_60 (e : Evidence) :
    (review check_a738fb39af4d_60 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a738fb39af4d_60.exception = .yes) ∧
    (review check_a738fb39af4d_60 e = ordinary check_a738fb39af4d_60.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a738fb39af4d_60.exception = .no ∧ e.happened check_a738fb39af4d_60.action = .yes) :=
  ⟨exception_iff check_a738fb39af4d_60 e, main_iff check_a738fb39af4d_60 e⟩
example : tests check_a738fb39af4d_60 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第四条（节选）　劳动合同应当以书面形式订立，但本条例有特别规定的除外。
义务事项明示除外核对
-/
def check_0c5515efa38c_4 : Rule :=
  ⟨"劳动合同", .duty, "以书面形式订立", "本条例有特别规定的"⟩
theorem rule_0c5515efa38c_4 (e : Evidence) :
    (review check_0c5515efa38c_4 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0c5515efa38c_4.exception = .yes) ∧
    (review check_0c5515efa38c_4 e = ordinary check_0c5515efa38c_4.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0c5515efa38c_4.exception = .no ∧ e.happened check_0c5515efa38c_4.action = .yes) :=
  ⟨exception_iff check_0c5515efa38c_4 e, main_iff check_0c5515efa38c_4 e⟩
example : tests check_0c5515efa38c_4 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第二十七条（节选）　场内经营者出售商品，应当按照国家有关规定或者商业惯例向商品购买者出具购货凭证，但农民销售自产自销的食用农产品除外。
义务事项明示除外核对
-/
def check_4f1af66b8aff_27 : Rule :=
  ⟨"场内经营者出售商品，", .duty, "按照国家有关规定或者商业惯例向商品购买者出具购货凭证", "农民销售自产自销的食用农产品"⟩
theorem rule_4f1af66b8aff_27 (e : Evidence) :
    (review check_4f1af66b8aff_27 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4f1af66b8aff_27.exception = .yes) ∧
    (review check_4f1af66b8aff_27 e = ordinary check_4f1af66b8aff_27.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4f1af66b8aff_27.exception = .no ∧ e.happened check_4f1af66b8aff_27.action = .yes) :=
  ⟨exception_iff check_4f1af66b8aff_27 e, main_iff check_4f1af66b8aff_27 e⟩
example : tests check_4f1af66b8aff_27 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第二十八条（节选）　公告、文件、证件、地图、地理教科书、地名志、地名词典、房地产广告必须使用依法批准的地名。但历史上使用的地名除外。
义务事项明示除外核对
-/
def check_ca0bdcdcb82c_28 : Rule :=
  ⟨"公告、文件、证件、地图、地理教科书、地名志、地名词典、房地产广告", .duty, "使用依法批准的地名", "历史上使用的地名"⟩
theorem rule_ca0bdcdcb82c_28 (e : Evidence) :
    (review check_ca0bdcdcb82c_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_ca0bdcdcb82c_28.exception = .yes) ∧
    (review check_ca0bdcdcb82c_28 e = ordinary check_ca0bdcdcb82c_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_ca0bdcdcb82c_28.exception = .no ∧ e.happened check_ca0bdcdcb82c_28.action = .yes) :=
  ⟨exception_iff check_ca0bdcdcb82c_28 e, main_iff check_ca0bdcdcb82c_28 e⟩
example : tests check_ca0bdcdcb82c_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三十三条（节选）　本市制定与外商投资企业生产经营活动密切相关的规范性文件和政策措施，应当在施行前留出必要的适应调整期，但国家另有规定以及公布后不立即施行将有碍施行的除外。
义务事项明示除外核对
-/
def check_c9d2e14e3855_33 : Rule :=
  ⟨"本市制定与外商投资企业生产经营活动密切相关的规范性文件和政策措施，", .duty, "在施行前留出必要的适应调整期", "国家另有规定以及公布后不立即施行将有碍施行的"⟩
theorem rule_c9d2e14e3855_33 (e : Evidence) :
    (review check_c9d2e14e3855_33 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c9d2e14e3855_33.exception = .yes) ∧
    (review check_c9d2e14e3855_33 e = ordinary check_c9d2e14e3855_33.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c9d2e14e3855_33.exception = .no ∧ e.happened check_c9d2e14e3855_33.action = .yes) :=
  ⟨exception_iff check_c9d2e14e3855_33 e, main_iff check_c9d2e14e3855_33 e⟩
example : tests check_c9d2e14e3855_33 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第五十五条（节选）　女方在怀孕期间、分娩后一年内或者终止妊娠后六个月内，男方不得提出离婚；但是，女方提出离婚或者人民法院认为确有必要受理男方离婚请求的除外。
禁止事项明示除外核对
-/
def check_60170d42a2fb_55 : Rule :=
  ⟨"女方在怀孕期间、分娩后一年内或者终止妊娠后六个月内，男方", .ban, "提出离婚", "女方提出离婚或者人民法院认为确有必要受理男方离婚请求的"⟩
theorem rule_60170d42a2fb_55 (e : Evidence) :
    (review check_60170d42a2fb_55 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_60170d42a2fb_55.exception = .yes) ∧
    (review check_60170d42a2fb_55 e = ordinary check_60170d42a2fb_55.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_60170d42a2fb_55.exception = .no ∧ e.happened check_60170d42a2fb_55.action = .yes) :=
  ⟨exception_iff check_60170d42a2fb_55 e, main_iff check_60170d42a2fb_55 e⟩
example : tests check_60170d42a2fb_55 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第二十四条（节选）　快件外包装有明显破损等异常情形的，快递企业应当告知收件人先验收内件再签收。快递企业与寄件人对验收另有约定的除外。
义务事项明示除外核对
-/
def check_363926a23f66_24 : Rule :=
  ⟨"快件外包装有明显破损等异常情形的，快递企业", .duty, "告知收件人先验收内件再签收", "快递企业与寄件人对验收另有约定的"⟩
theorem rule_363926a23f66_24 (e : Evidence) :
    (review check_363926a23f66_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_363926a23f66_24.exception = .yes) ∧
    (review check_363926a23f66_24 e = ordinary check_363926a23f66_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_363926a23f66_24.exception = .no ∧ e.happened check_363926a23f66_24.action = .yes) :=
  ⟨exception_iff check_363926a23f66_24 e, main_iff check_363926a23f66_24 e⟩
example : tests check_363926a23f66_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第二十六条（节选）　对无法递送的快件，快递企业应当退回寄件人。快递企业与寄件人另有约定的除外。
义务事项明示除外核对
-/
def check_363926a23f66_26 : Rule :=
  ⟨"对无法递送的快件，快递企业", .duty, "退回寄件人", "快递企业与寄件人另有约定的"⟩
theorem rule_363926a23f66_26 (e : Evidence) :
    (review check_363926a23f66_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_363926a23f66_26.exception = .yes) ∧
    (review check_363926a23f66_26 e = ordinary check_363926a23f66_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_363926a23f66_26.exception = .no ∧ e.happened check_363926a23f66_26.action = .yes) :=
  ⟨exception_iff check_363926a23f66_26 e, main_iff check_363926a23f66_26 e⟩
example : tests check_363926a23f66_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第五条（节选）　在本市举行集会、游行、示威，必须依法向主管机关提出申请并获得许可。但依照《中华人民共和国集会游行示威法》有关规定不需申请的除外。
义务事项明示除外核对
-/
def check_eb353d980f9d_5 : Rule :=
  ⟨"在本市举行集会、游行、示威，", .duty, "依法向主管机关提出申请并获得许可", "依照《中华人民共和国集会游行示威法》有关规定不需申请的"⟩
theorem rule_eb353d980f9d_5 (e : Evidence) :
    (review check_eb353d980f9d_5 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_eb353d980f9d_5.exception = .yes) ∧
    (review check_eb353d980f9d_5 e = ordinary check_eb353d980f9d_5.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_eb353d980f9d_5.exception = .no ∧ e.happened check_eb353d980f9d_5.action = .yes) :=
  ⟨exception_iff check_eb353d980f9d_5 e, main_iff check_eb353d980f9d_5 e⟩
example : tests check_eb353d980f9d_5 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第十四条（节选）　自然人、法人和非法人组织对其合法取得的数据，可以依法使用、加工。法律、行政法规另有规定或者当事人另有约定的除外。
可选事项明示除外核对
-/
def check_73ae098bb7c2_14 : Rule :=
  ⟨"自然人、法人和非法人组织对其合法取得的数据，", .option, "依法使用、加工", "法律、行政法规另有规定或者当事人另有约定的"⟩
theorem rule_73ae098bb7c2_14 (e : Evidence) :
    (review check_73ae098bb7c2_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_73ae098bb7c2_14.exception = .yes) ∧
    (review check_73ae098bb7c2_14 e = ordinary check_73ae098bb7c2_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_73ae098bb7c2_14.exception = .no ∧ e.happened check_73ae098bb7c2_14.action = .yes) :=
  ⟨exception_iff check_73ae098bb7c2_14 e, main_iff check_73ae098bb7c2_14 e⟩
example : tests check_73ae098bb7c2_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二十七条（节选）　禁止出售寿穴，但为死者的健在配偶留作合葬的寿穴、无子女的老年人或者有其他特殊情况者购买的寿穴除外。
禁止事项明示除外核对
-/
def check_39929d89fc2b_27 : Rule :=
  ⟨"", .ban, "出售寿穴", "为死者的健在配偶留作合葬的寿穴、无子女的老年人或者有其他特殊情况者购买的寿穴"⟩
theorem rule_39929d89fc2b_27 (e : Evidence) :
    (review check_39929d89fc2b_27 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_39929d89fc2b_27.exception = .yes) ∧
    (review check_39929d89fc2b_27 e = ordinary check_39929d89fc2b_27.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_39929d89fc2b_27.exception = .no ∧ e.happened check_39929d89fc2b_27.action = .yes) :=
  ⟨exception_iff check_39929d89fc2b_27 e, main_iff check_39929d89fc2b_27 e⟩
example : tests check_39929d89fc2b_27 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二十二条（节选）　行业协会商会的会长（理事长）、副会长（副理事长）、秘书长是行业协会商会的负责人，可以按照章程规定担任行业协会商会的法定代表人，但聘用的秘书长除外。
可选事项明示除外核对
-/
def check_3795c534d58a_22 : Rule :=
  ⟨"行业协会商会的会长（理事长）、副会长（副理事长）、秘书长是行业协会商会的负责人，", .option, "按照章程规定担任行业协会商会的法定代表人", "聘用的秘书长"⟩
theorem rule_3795c534d58a_22 (e : Evidence) :
    (review check_3795c534d58a_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_3795c534d58a_22.exception = .yes) ∧
    (review check_3795c534d58a_22 e = ordinary check_3795c534d58a_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_3795c534d58a_22.exception = .no ∧ e.happened check_3795c534d58a_22.action = .yes) :=
  ⟨exception_iff check_3795c534d58a_22 e, main_iff check_3795c534d58a_22 e⟩
example : tests check_3795c534d58a_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
