import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第三十七条（节选）　承办单位有下列情形之一的，由12345热线工作机构进行督办：（一）未按照规定期限签收；（二）未按照规定期限办结；（三）未按照规范内容反馈办理情况；（四）未按照要求更新热线知识库。
择一事由和适用性核对
-/
def check_1880feb9a82f_37 : Rule :=
  ⟨"承办单位有下列情形之一的，由12345热线工作机构进行督办：", .trigger, "未按照规定期限签收", "未按照规定期限办结", ["未按照规范内容反馈办理情况",
   "未按照要求更新热线知识库"]⟩
theorem rule_1880feb9a82f_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1880feb9a82f_37 s xs = hit check_1880feb9a82f_37.mode ↔
      s = .yes ∧ xs.length = count check_1880feb9a82f_37 ∧ witness check_1880feb9a82f_37.mode ∈ xs :=
  hit_iff check_1880feb9a82f_37 s xs
example : tests check_1880feb9a82f_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第九条（节选）　从事巡游车经营的，申请人应当向所在地承担出租汽车行政审批职责的部门提出申请，并符合下列条件：（一）依法取得巡游车经营权；（二）有与巡游车经营权数量相匹配，并符合规定条件的车辆和驾驶员；（三）有与经营业务相适应的管理人员、经营场所、停车场地、设施设备；（四）有健全的经营管理、安全生产管理、服务质量保障和投诉举报处理等制度；（五）法律、法规和部门规章规定的其他条件。
逐项履行和适用性核对
-/
def check_339beb2e424b_9 : Rule :=
  ⟨"从事巡游车经营的，申请人应当向所在地承担出租汽车行政审批职责的部门提出申请，并符合下列条件：", .joint, "依法取得巡游车经营权", "有与巡游车经营权数量相匹配，并符合规定条件的车辆和驾驶员", ["有与经营业务相适应的管理人员、经营场所、停车场地、设施设备",
   "有健全的经营管理、安全生产管理、服务质量保障和投诉举报处理等制度",
   "法律、法规和部门规章规定的其他条件"]⟩
theorem rule_339beb2e424b_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_339beb2e424b_9 s xs = hit check_339beb2e424b_9.mode ↔
      s = .yes ∧ xs.length = count check_339beb2e424b_9 ∧ witness check_339beb2e424b_9.mode ∈ xs :=
  hit_iff check_339beb2e424b_9 s xs
example : tests check_339beb2e424b_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第六十二条（节选）　建设工程竣工验收前，建设单位和个人应当及时向原建设工程规划许可证颁发机关申请规划核实，并提交下列材料：（一）建设工程规划许可证及附件；（二）依法取得相应测绘资质证书的单位测绘的竣工图等资料；（三）国家、省、市规定的其他材料。
逐项履行和适用性核对
-/
def check_67ab0d795a1d_62 : Rule :=
  ⟨"建设工程竣工验收前，建设单位和个人应当及时向原建设工程规划许可证颁发机关申请规划核实，并提交下列材料：", .joint, "建设工程规划许可证及附件", "依法取得相应测绘资质证书的单位测绘的竣工图等资料", ["国家、省、市规定的其他材料"]⟩
theorem rule_67ab0d795a1d_62 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_67ab0d795a1d_62 s xs = hit check_67ab0d795a1d_62.mode ↔
      s = .yes ∧ xs.length = count check_67ab0d795a1d_62 ∧ witness check_67ab0d795a1d_62.mode ∈ xs :=
  hit_iff check_67ab0d795a1d_62 s xs
example : tests check_67ab0d795a1d_62 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
