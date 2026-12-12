import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第二十四条（节选）　政府投资建设的经营性公共停车场和用于经营的路内停车泊位停放机动车，有下列情形之一的，免收机动车停车服务费：（一）机动车停放时间三十分钟以内的；（二）持有残疾人驾驶证的残疾人驾驶车辆停放时间三小时以内的；（三）执行任务的军车、警车、消防车、救护车、救灾抢险车、进行作业的环境卫生专用车、市政设施养护维修专用车和其他正在执行公务的车辆；（四）法律、法规规定的其他情形。
列举情形择一核对
-/
def check_8f469c6285a3_24 : Rule := ⟨"政府投资建设的经营性公共停车场和用于经营的路内停车泊位停放机动车，有", "下列情形之一的，免收机动车停车服务费",
    "机动车停放时间三十分钟以内的", "持有残疾人驾驶证的残疾人驾驶车辆停放时间三小时以内的", ["执行任务的军车、警车、消防车、救护车、救灾抢险车、进行作业的环境卫生专用车、市政设施养护维修专用车和其他正在执行公务的车辆", "法律、法规规定的其他情形"], some "法律、法规规定的其他情形"⟩
theorem rule_8f469c6285a3_24 (e : Evidence) :
    review check_8f469c6285a3_24 e = .triggered ↔ hit check_8f469c6285a3_24 e :=
  hit_iff check_8f469c6285a3_24 e
example : tests check_8f469c6285a3_24 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第三十一条（节选）　物业服务企业违反本条例规定，有下列情形之一的，由县级以上物业管理行政主管部门责令限期改正；逾期未改正的，处5千元以上3万元以下罚款：（一）未按规定公示电梯故障、事故隐患和故障排除、电梯维修等情况的；（二）电梯日常运行维护费用单独收取的，未专款专用或者每年未向业主公布费用支出情况的；（三）以拖欠物业费为由限制使用电梯的。
列举情形择一核对
-/
def check_f9bdb0fbea7b_31 : Rule := ⟨"物业服务企业违反本条例规定，有", "下列情形之一的，由县级以上物业管理行政主管部门责令限期改正；逾期未改正的，处5千元以上3万元以下罚款",
    "未按规定公示电梯故障、事故隐患和故障排除、电梯维修等情况的", "电梯日常运行维护费用单独收取的，未专款专用或者每年未向业主公布费用支出情况的", ["以拖欠物业费为由限制使用电梯的"], none⟩
theorem rule_f9bdb0fbea7b_31 (e : Evidence) :
    review check_f9bdb0fbea7b_31 e = .triggered ↔ hit check_f9bdb0fbea7b_31 e :=
  hit_iff check_f9bdb0fbea7b_31 e
example : tests check_f9bdb0fbea7b_31 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
