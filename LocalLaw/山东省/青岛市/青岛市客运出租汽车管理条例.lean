import Std

/- 《青岛市客运出租汽车管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-06-15
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市客运出租汽车管理条例»

/- 原文
第九条　出租汽车经营者、驾驶员在抢险救灾、重大活动保障等政府指令性运输任务中做出突出贡献的，或者拾金不昧、见义勇为、救死扶伤等事迹突出的，予以表彰奖励。
-/

/- 出租汽车经营者和驾驶员表彰奖励条件。条列政府指令运输有突出贡献或有拾金不昧等突出事迹受表彰 -/
def taxiServiceRecognition (operator driver governmentTransportTask outstandingContribution outstandingPublicServiceDeed : Bool) : Bool :=
  (operator || driver) && ((governmentTransportTask && outstandingContribution) || outstandingPublicServiceDeed)

theorem taxiServiceRecognitionBoundary :
    taxiServiceRecognition true true true true true = true ∧ taxiServiceRecognition true true true false false = false := by decide

example : taxiServiceRecognition true true true true true = true := by decide
example : taxiServiceRecognition true true true false false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市客运出租汽车管理条例»
