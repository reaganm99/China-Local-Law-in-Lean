import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第二十六条（节选）　服务对象可以根据自身实际情况，为参加服务的义工提供必要的专门培训和相应的物质保障。
明列依据与可选行为核对
-/
def check_859ead5dff3e_26 : Rule :=
  ⟨"服务对象", .option, .circumstance, "根据自身实际情况", "为参加服务的义工提供必要的专门培训和相应的物质保障"⟩
theorem rule_859ead5dff3e_26 (e : Evidence) :
    review check_859ead5dff3e_26 e = .matched ↔ confirmed check_859ead5dff3e_26 e :=
  matched_iff check_859ead5dff3e_26 e
example : tests check_859ead5dff3e_26 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第十七条（节选）　专门委员会和工作机构在组织代表开展活动时，根据活动的需要，安排听取本级或者下级国家机关及有关单位的工作情况报告。
实际情况和需要核对
-/
def check_a6ad4f9b4303_17 : Rule :=
  ⟨"专门委员会和工作机构在组织代表开展活动时，", .record, .need, "根据活动的需要", "安排听取本级或者下级国家机关及有关单位的工作情况报告"⟩
theorem rule_a6ad4f9b4303_17 (e : Evidence) :
    review check_a6ad4f9b4303_17 e = .matched ↔ confirmed check_a6ad4f9b4303_17 e :=
  matched_iff check_a6ad4f9b4303_17 e
example : tests check_a6ad4f9b4303_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第六条（节选）　市政府公用事业的行业主管部门是特许经营的监管部门，市政府其他职能部门根据各自职责协助履行相应的监管职能。
明列依据与办理记录核对
-/
def check_0549520b35d8_6 : Rule :=
  ⟨"市政府公用事业的行业主管部门是特许经营的监管部门，市政府其他职能部门", .record, .division, "根据各自职责", "协助履行相应的监管职能"⟩
theorem rule_0549520b35d8_6 (e : Evidence) :
    review check_0549520b35d8_6 e = .matched ↔ confirmed check_0549520b35d8_6 e :=
  matched_iff check_0549520b35d8_6 e
example : tests check_0549520b35d8_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第十一条（节选）　市住房建设部门可以根据深圳市工程建设实际，编制和发布工程建设技术规范，
明列依据与可选行为核对
-/
def check_0fff5969e256_11 : Rule :=
  ⟨"市住房建设部门", .option, .circumstance, "根据深圳市工程建设实际", "编制和发布工程建设技术规范"⟩
theorem rule_0fff5969e256_11 (e : Evidence) :
    review check_0fff5969e256_11 e = .matched ↔ confirmed check_0fff5969e256_11 e :=
  matched_iff check_0fff5969e256_11 e
example : tests check_0fff5969e256_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第三条（节选）　房屋装饰装修产生的建筑废弃物按照《深圳市建筑废弃物减排与利用条例》和本市其他相关规定处理。
明列依据与办理记录核对
-/
def check_c9757f2a337c_3 : Rule :=
  ⟨"房屋装饰装修产生的建筑废弃物", .record, .rule, "按照《深圳市建筑废弃物减排与利用条例》和本市其他相关规定", "处理"⟩
theorem rule_c9757f2a337c_3 (e : Evidence) :
    review check_c9757f2a337c_3 e = .matched ↔ confirmed check_c9757f2a337c_3 e :=
  matched_iff check_c9757f2a337c_3 e
example : tests check_c9757f2a337c_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第十八条（节选）　区主管部门根据生活垃圾定时定点投放制度和本行政区域实际情况，确定生活垃圾具体投放时间段。
实际情况和需要核对
-/
def check_c9757f2a337c_18 : Rule :=
  ⟨"区主管部门", .record, .circumstance, "根据生活垃圾定时定点投放制度和本行政区域实际情况", "确定生活垃圾具体投放时间段"⟩
theorem rule_c9757f2a337c_18 (e : Evidence) :
    review check_c9757f2a337c_18 e = .matched ↔ confirmed check_c9757f2a337c_18 e :=
  matched_iff check_c9757f2a337c_18 e
example : tests check_c9757f2a337c_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第三十七条（节选）　经市主管部门会同有关部门认定的资源综合利用企业、项目或者产品，按照国家及省、市有关规定享受税收优惠政策。
明列依据与办理记录核对
-/
def check_b8df6aa54308_37 : Rule :=
  ⟨"经市主管部门会同有关部门认定的资源综合利用企业、项目或者产品，", .record, .rule, "按照国家及省、市有关规定", "享受税收优惠政策"⟩
theorem rule_b8df6aa54308_37 (e : Evidence) :
    review check_b8df6aa54308_37 e = .matched ↔ confirmed check_b8df6aa54308_37 e :=
  matched_iff check_b8df6aa54308_37 e
example : tests check_b8df6aa54308_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四十七条（节选）　按照国家统计法律的规定，建立资源综合利用统计制度，
明列依据与办理记录核对
-/
def check_b8df6aa54308_47 : Rule :=
  ⟨"", .record, .rule, "按照国家统计法律的规定", "建立资源综合利用统计制度"⟩
theorem rule_b8df6aa54308_47 (e : Evidence) :
    review check_b8df6aa54308_47 e = .matched ↔ confirmed check_b8df6aa54308_47 e :=
  matched_iff check_b8df6aa54308_47 e
example : tests check_b8df6aa54308_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
