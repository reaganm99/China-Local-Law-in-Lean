import Std

/- 《遂宁市养老机构管理条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市养老机构管理条例»

/- 原文
第十一条　养老机构发现入住老年人为传染病患者或者疑似传染病患者的，应当及时向所在地的疾病预防控制机构报告，并配合实施卫生处理、隔离等预防控制措施；发现入住老年人为疑似精神障碍患者的，应当及时通知其代理人，配合采取相应措施。
-/

/- 疑似精神障碍情形下的代理人通知。发现入住老年人为疑似精神障碍患者时，应当及时通知其代理人。 -/
def noticeDutySatisfied (suspected timelyNotice : Bool) : Bool :=
  !suspected || timelyNotice

theorem suspicionRequiresAgentNotice (timelyNotice : Bool)
    (h : noticeDutySatisfied true timelyNotice = true) : timelyNotice = true := by
  simpa [noticeDutySatisfied] using h

example : noticeDutySatisfied true true = true := rfl
example : noticeDutySatisfied true false = false := rfl

end LocalLaw.«四川省».«遂宁市».«遂宁市养老机构管理条例»
