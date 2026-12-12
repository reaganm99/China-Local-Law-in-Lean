import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第三十一条（节选）　政府全额投资建设的经营性公共停车场和用于经营的路内停车泊位停放机动车，有下列情形之一的，免收停车服务费：（一）停放时间三十分钟以内的；（二）持有残疾人驾驶证的残疾人驾驶车辆停放时间三小时以内的；（三）执行任务的军车、警车、消防车、救护车、救灾抢险车，进行作业的环境卫生专用车、市政设施养护维修专用车，其他正在执行公务的车辆；（四）法律、法规规定的其他情形。
列举情形择一核对
-/
def check_ca3aba27e2bb_31 : Rule := ⟨"政府全额投资建设的经营性公共停车场和用于经营的路内停车泊位停放机动车，有", "下列情形之一的，免收停车服务费",
    "停放时间三十分钟以内的", "持有残疾人驾驶证的残疾人驾驶车辆停放时间三小时以内的", ["执行任务的军车、警车、消防车、救护车、救灾抢险车，进行作业的环境卫生专用车、市政设施养护维修专用车，其他正在执行公务的车辆", "法律、法规规定的其他情形"], some "法律、法规规定的其他情形"⟩
theorem rule_ca3aba27e2bb_31 (e : Evidence) :
    review check_ca3aba27e2bb_31 e = .triggered ↔ hit check_ca3aba27e2bb_31 e :=
  hit_iff check_ca3aba27e2bb_31 e
example : tests check_ca3aba27e2bb_31 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
